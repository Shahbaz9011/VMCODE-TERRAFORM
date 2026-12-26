resource_group = {
  rg1 = {
    name     = "RG-Prod-01"
    location = "canadaeast"
  }
}

virtual_network = {
  vnet1 = {
    name                = "VNET-Prod-01"
    resource_group_name = "RG-Prod-01"
    location            = "canadaeast"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name                 = "frontend-Prod-01"
    resource_group_name  = "RG-Prod-01"
    virtual_network_name = "VNET-Prod-01"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  pip1 = {
    name                = "pip-Prod-1"
    resource_group_name = "RG-Prod-01"
    location            = "canadaeast"
    allocation_method   = "Static"
  }
}

vms = {
  vm1 = {
    vmname               = "Prod-VM1"
    location             = "canadaeast"
    resource_group_name  = "RG-Prod-01"
    subnetname           = "frontend-Prod-01"
    virtual_network_name = "VNET-Prod-01"
    pipname              = "pip-Prod-1"
    nicname              = "NIC-Prod-01"
    username             = "azureuser"
    admin_password       = "Password1234!"
    osdiskname           = "myosdisk1"
    nsgname              = "nsg-Prod-1"

  }
}