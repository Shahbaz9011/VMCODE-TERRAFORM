module "azurerm_resource_group" {
  source         = "../../module/azurerm_resource_group"
  resource_group = var.resource_group
}

module "azurerm_virtual_network" {
  depends_on      = [module.azurerm_resource_group]
  source          = "../../module/azurerm_vnet"
  virtual_network = var.virtual_network
}

module "subnet" {
  depends_on      = [module.azurerm_virtual_network]
  source = "../../module/azurerm_subnet"
  subnet = var.subnet
}

module "azurerm_public_ip" {
  depends_on = [module.subnet]
  source     = "../../module/azurerm_pip"
  public_ip  = var.public_ip
}

module "azurerm_virtual_Machine" {
  depends_on = [module.subnet, module.azurerm_public_ip]
  source     = "../../module/azurerm_virtual_machine"
  vms        = var.vms

}