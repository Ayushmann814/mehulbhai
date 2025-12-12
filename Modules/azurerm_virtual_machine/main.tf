resource "azurerm_network_interface" "nic-tf" {
  for_each            = var.vms
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg
  
  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations
    content {
      name                          = ip_configuration.value.ip_name
      subnet_id = data.azurerm_subnet.subnets[each.key].id
      private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    }
  }
}

resource "azurerm_virtual_machine" "vm-tf" {
  for_each = var.vms
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.rg
  network_interface_ids = [
    azurerm_network_interface.nic-tf[each.key].id
  ]
  vm_size               = each.value.vm_size

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  # delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  dynamic "storage_image_reference" {
  for_each = each.value.storage_image_reference
  content { 
    publisher = storage_image_reference.value.publisher
    offer     = storage_image_reference.value.offer
    sku       = storage_image_reference.value.sku
    version   = storage_image_reference.value.version
  }
 }
 storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
 dynamic "os_profile" {
  for_each = each.value.os_profile
  content {
  
    computer_name  = os_profile.value.computer_name
    admin_username = os_profile.value.admin_username
    admin_password = os_profile.value.admin_password
  }
 }
 dynamic "os_profile_linux_config" {
  for_each = each.value.os_profile_linux_config
  content {
    
    disable_password_authentication = os_profile_linux_config.value.disable_password_authentication
  }
 }

  tags = {
    environment = "staging"
  }
}

