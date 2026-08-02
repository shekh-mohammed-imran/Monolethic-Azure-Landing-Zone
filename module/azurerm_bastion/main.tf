resource "azurerm_bastion_host" "bastion" {
    for_each = var.bastion
    name                = each.value.name
    resource_group_name = each.value.resource_group_name
    location            = each.value.location

    sku           = "Standard"

    ip_configuration {
      name = "bastion-prod"
      subnet_id = data.azurerm_subnet.subnet[each.key].id
      public_ip_address_id = data.azurerm_public_ip.pipd[each.key].id
    }
  
}

data "azurerm_subnet" "subnet" {
    for_each = var.bastion
    name                 = each.value.subnet_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
}

data "azurerm_public_ip" "pipd" {
    for_each = var.bastion
    name                = each.value.public_ip_name
    resource_group_name = each.value.resource_group_name
  
}