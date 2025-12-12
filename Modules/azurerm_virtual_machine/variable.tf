variable "vms"{
    type = map(object({
      nic_name = string
      location = string
      rg = string
      ip_configurations = map(object({
     ip_name = string
        private_ip_address_allocation = string
      }))
      subnet_name = string
      virtual_network_name = string
      name = string
      vm_size = string
      storage_image_reference = map(object({
      publisher = string
      offer = string
      sku = string
      version = string
      }))
os_profile = map(object({
 computer_name = string
 admin_username = string
 admin_password = string
}))
os_profile_linux_config = map(object({
  disable_password_authentication = bool
}))



    }))
}

