# Информация об образе
output "image_id" {
  description = "ID используемого образа"
  value       = data.yandex_compute_image.os_image.id
}

output "image_name" {
  description = "Имя используемого образа"
  value       = data.yandex_compute_image.os_image.name
}

# Информация о ВМ
output "vm_id" {
  description = "ID созданной виртуальной машины"
  value       = yandex_compute_instance.vm.id
}

output "vm_name" {
  description = "Имя виртуальной машины"
  value       = yandex_compute_instance.vm.name
}

output "private_ip" {
  description = "Внутренний IP адрес ВМ"
  value       = yandex_compute_instance.vm.network_interface[0].ip_address
}

output "public_ip" {
  description = "Публичный IP адрес ВМ (если назначен)"
  value       = var.assign_public_ip ? yandex_compute_instance.vm.network_interface[0].nat_ip_address : null
}

# Информация о дисках
output "boot_disk_id" {
  description = "ID загрузочного диска"
  value       = yandex_compute_disk.boot_disk.id
}

output "boot_disk_name" {
  description = "Имя загрузочного диска"
  value       = yandex_compute_disk.boot_disk.name
}

output "additional_disk_id" {
  description = "ID дополнительного диска"
  value       = var.create_additional_disk ? yandex_compute_disk.additional_disk[0].id : (var.attach_disk_id != null ? var.attach_disk_id : null)
}

output "additional_disk_name" {
  description = "Имя дополнительного диска"
  value       = var.create_additional_disk ? yandex_compute_disk.additional_disk[0].name : null
}

# Прочая информация
output "fqdn" {
  description = "FQDN виртуальной машины"
  value       = yandex_compute_instance.vm.fqdn
}

output "zone" {
  description = "Зона доступности ВМ"
  value       = yandex_compute_instance.vm.zone
}