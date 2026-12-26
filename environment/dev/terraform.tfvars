resource_group = {
  rg1 = {
    name     = "RG-DEV-01"
    location = "canadaeast"
  }
}

virtual_network = {
  vnet1 = {
    name                = "VNET-DEV-01"
    resource_group_name = "RG-DEV-01"
    location            = "canadaeast"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name                 = "frontend-DEV-01"
    resource_group_name  = "RG-DEV-01"
    virtual_network_name = "VNET-DEV-01"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  pip1 = {
    name                = "pip-dev-1"
    resource_group_name = "RG-DEV-01"
    location            = "canadaeast"
    allocation_method   = "Static"
  }
}

vms = {
  vm1 = {
    vmname               = "DEV-VM1"
    location             = "canadaeast"
    resource_group_name  = "RG-DEV-01"
    subnetname           = "frontend-DEV-01"
    virtual_network_name = "VNET-DEV-01"
    pipname              = "pip-dev-1"
    nicname              = "NIC-DEV-01"
    username             = "azureuser"
    admin_password       = "Password1234!"
    osdiskname           = "myosdisk1"
    nsgname              = "nsg-dev-1"

  }
}