resource "azurerm_public_ip" "pub" {
    for_each = var.pip
    name                = each.value.name
    resource_group_name = each.value.resource_group_name    
    location            = each.value.location
    allocation_method   = "Static"
  
}