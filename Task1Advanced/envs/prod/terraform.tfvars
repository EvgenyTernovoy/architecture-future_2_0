yc_token     = "your_oauth_token_here"
yc_cloud_id  = "your_cloud_id_here"
yc_folder_id = "your_folder_id_here"

vm_name = "production-vm"
cpu_count = 8
ram_size = 8

# Используем Ubuntu 20.04 LTS
image_family = "ubuntu-2004-lts"

# Все диски на SSD для production
boot_disk_type = "network-ssd"
boot_disk_size = 30

subnet_id = "e9bik3tkrdjk2o8b1nv2"
assign_public_ip = false
create_additional_disk = true
additional_disk_size = 100
additional_disk_type = "network-ssd"

labels = {
  environment = "production"
  project     = "myproject"
  os-family   = "ubuntu"
  criticality = "high"
  backup      = "enabled"
}