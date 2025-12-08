yc_token     = "your_oauth_token_here"
yc_cloud_id  = "your_cloud_id_here"
yc_folder_id = "your_folder_id_here"

vm_name = "development-vm"
cpu_count = 2
ram_size = 2

# Используем Ubuntu 22.04
image_family = "ubuntu-2204-lts"

subnet_id = "e9bik3tkrdjk2o8b1nv0"
assign_public_ip = true
create_additional_disk = false

labels = {
  environment = "dev"
  project     = "myproject"
  os-family   = "ubuntu"
}