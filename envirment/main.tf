module "resource_gruop" {
  source = "../module/AZURERM_RG"
  rg1    = var.rg1
}

module "subnet" {
  depends_on = [module.resource_gruop, module.virtual_network]
  source     = "../module/AZURERM_SUBNET"
  sub        = var.sub
}

module "nsg" {
  depends_on = [module.resource_gruop, module.subnet]
  source     = "../module/AZURERM_NSG"
  nsg        = var.nsg
}

module "pip" {
  depends_on = [module.resource_gruop]
  source     = "../module/AZURERM_PIP"
  pip        = var.pip
}

module "nat" {
  depends_on = [module.resource_gruop]
  source     = "../module/azurerm_nat"
  nat        = var.nat
}

module "storage" {
  depends_on = [module.resource_gruop]
  source     = "../module/AZURERM_SD"
  sd1        = var.sd1
}

module "application-gateway" {
  depends_on = [module.resource_gruop, module.subnet, module.pip, module.interface]
  source     = "../module/azurerm_app_gateway"
  app        = var.app
}
module "bastion" {
  depends_on = [module.subnet, module.resource_gruop]
  source     = "../module/azurerm_bastion"
  bastion    = var.bastion
}

module "database" {
  depends_on = [module.resource_gruop]
  source     = "../module/azurerm_database"
  db         = var.db
}

module "virtual_network" {
  depends_on = [module.resource_gruop]
  source     = "../module/AZURERM_VNET"
  vnet1      = var.vnet1

}

module "vm" {
  depends_on = [module.resource_gruop, module.subnet, module.nsg, module.pip, module.nat, module.storage, module.application-gateway, module.bastion, module.database, module.virtual_network]
  source     = "../module/AZURERM_VM"
  vms        = var.vms

}

module "interface" {
  depends_on = [module.resource_gruop, module.subnet]
  source     = "../module/AZURERM_NIC"
  nic        = var.nic

}