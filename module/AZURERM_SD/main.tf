resource "azurerm_storage_account" "sd" {
    for_each = var.sd1
    name                     = each.value.name  
    resource_group_name      = each.value.resource_group_name
    location                 = each.value.location
    account_tier             = "Standard"
    account_replication_type = "LRS"
  
}