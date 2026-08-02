resource "azurerm_nat_gateway" "nat" {
    for_each = var.nat
    name                = each.value.name
    resource_group_name = each.value.resource_group_name
    location            = each.value.location
    sku_name           = "Standard"
  
}

resource "azurerm_nat_gateway_public_ip_association" "natpip" {
    for_each = var.nat
    nat_gateway_id = azurerm_nat_gateway.nat[each.key].id
  public_ip_address_id = data.azurerm_public_ip.pipd[each.key].id
}

data "azurerm_public_ip" "pipd" {
    for_each = var.nat
    name                = each.value.public_ip_name
    resource_group_name = each.value.resource_group_name
  
}

resource "azurerm_subnet_nat_gateway_association" "sudd" {
    for_each = var.nat
    subnet_id      = data.azurerm_subnet.subnet[each.key].id
    nat_gateway_id = azurerm_nat_gateway.nat[each.key].id
  
}

data "azurerm_subnet" "subnet" {
    for_each = var.nat
    name                 = each.value.subnet_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
}

resource "azurerm_subnet_nat_gateway_association" "web" {
    for_each = var.nat
    subnet_id      = data.azurerm_subnet.subnet1[each.key].id
    nat_gateway_id = azurerm_nat_gateway.nat[each.key].id
  
}
data "azurerm_subnet" "subnet1" {
    for_each = var.nat
    name                 = each.value.subnet1_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
}