resource_group = {
  rg1 = {
    name     = "RG-QA-01"
    location = "canadaeast"
  }
}

virtual_network = {
  vnet1 = {
    name                = "VNET-QA-01"
    resource_group_name = "RG-QA-01"
    location            = "canadaeast"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name                 = "frontend-QA-01"
    resource_group_name  = "RG-QA-01"
    virtual_network_name = "VNET-QA-01"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  pip1 = {
    name                = "pip-QA-1"
    resource_group_name = "RG-QA-01"
    location            = "canadaeast"
    allocation_method   = "Static"
  }
}

vms = {
  vm1 = {
    vmname               = "QA-VM1"
    location             = "canadaeast"
    resource_group_name  = "RG-QA-01"
    subnetname           = "frontend-QA-01"
    virtual_network_name = "VNET-QA-01"
    pipname              = "pip-QA-1"
    nicname              = "NIC-QA-01"
    username             = "azureuser"
    admin_password       = "Password1234!"
    osdiskname           = "myosdisk1"
    nsgname              = "nsg-QA-1"

  }
}