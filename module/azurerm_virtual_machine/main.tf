
data "azurerm_subnet" "datasubnetblock" {
    for_each = var.vms
     name                 = each.value.subnetname
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "datapipblock" {
    for_each = var.vms
  name                = each.value.pipname
  resource_group_name = each.value.resource_group_name
}


resource "azurerm_network_interface" "nicblock" {

for_each = var.vms

  name                = each.value.nicname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.datasubnetblock[each.key].id
    public_ip_address_id = data.azurerm_public_ip.datapipblock[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_virtual_machine" "main" {
    for_each = var.vms
  name                  = each.value.vmname
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  network_interface_ids = [azurerm_network_interface.nicblock[each.key].id,
  ]
  vm_size               = "Standard_D2s_v3"


  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04"
    version   = "latest"
  }
  storage_os_disk {
    name              = each.value.osdiskname
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "${each.value.vmname}"
    admin_username = each.value.username
    admin_password = each.value.admin_password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = "Dev"
  }
}

resource "azurerm_network_security_group" "nsg" {
  for_each = var.vms
  name                = each.value.nsgname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  for_each = var.vms
  network_interface_id      = azurerm_network_interface.nicblock[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}
