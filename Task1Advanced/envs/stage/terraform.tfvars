yc_token     = "your_oauth_token_here"
yc_cloud_id  = "your_cloud_id_here"
yc_folder_id = "your_folder_id_here"

vm_name = "stage-vm"
cpu_count = 4
ram_size = 4

# Используем CentOS 7
image_family = "centos-7"

subnet_id = "e9bik3tkrdjk2o8b1nv1"
assign_public_ip = false
create_additional_disk = true
additional_disk_size = 50
additional_disk_type = "network-ssd"

labels = {
  environment = "stage"
  project     = "myproject"
  os-family   = "centos"
  criticality = "medium"
}