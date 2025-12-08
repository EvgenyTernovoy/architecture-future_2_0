# Получение информации об образе
data "yandex_compute_image" "os_image" {
  family = var.image_family
}

# Создание загрузочного диска отдельно (для возможности клонирования)
resource "yandex_compute_disk" "boot_disk" {
  name     = "${var.vm_name}-boot-disk"
  type     = var.boot_disk_type
  zone     = var.zone
  image_id = data.yandex_compute_image.os_image.id
  size     = var.boot_disk_size
  labels   = var.labels
}

# Создание виртуальной машины
resource "yandex_compute_instance" "vm" {
  name        = var.vm_name
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = var.cpu_count
    memory = var.ram_size
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot_disk.id
  }

  # Подключение существующего диска, если указан
  dynamic "secondary_disk" {
    for_each = var.attach_disk_id != null ? [1] : []
    content {
      disk_id = var.attach_disk_id
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.assign_public_ip
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_key_path)}"
  }

  labels = var.labels

  # Зависимость от загрузочного диска
  depends_on = [
    yandex_compute_disk.boot_disk
  ]
}

# Создание дополнительного диска (если нужно создать новый)
resource "yandex_compute_disk" "additional_disk" {
  count = var.create_additional_disk ? 1 : 0

  name     = "${var.vm_name}-additional-disk"
  type     = var.additional_disk_type
  zone     = var.zone
  size     = var.additional_disk_size
  labels   = merge(var.labels, { purpose = "additional-storage" })
}

# Привязка созданного диска к ВМ
resource "yandex_compute_instance_disk_attachment" "disk_attach" {
  count = var.create_additional_disk ? 1 : 0

  instance_id = yandex_compute_instance.vm.id
  disk_id     = yandex_compute_disk.additional_disk[0].id
  
  # Ждем создания ВМ и диска
  depends_on = [
    yandex_compute_instance.vm,
    yandex_compute_disk.additional_disk
  ]
}