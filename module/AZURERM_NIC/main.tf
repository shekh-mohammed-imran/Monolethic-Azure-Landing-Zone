resource "azurerm_network_interface" "nics" {
    for_each = var.nic
    name                = each.value.name
    resource_group_name = each.value.resource_group_name
    location            = each.value.location
    ip_configuration {
        name                          = each.value.ip_configuration_name
        subnet_id                     = data.azurerm_subnet.subnet[each.key].id
        private_ip_address_allocation = "Dynamic"
        
    }
  
}
data "azurerm_subnet" "subnet" {
    for_each = var.nic
    name                 = each.value.subnet_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
}

