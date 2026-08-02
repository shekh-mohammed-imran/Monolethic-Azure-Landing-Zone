# resource "azurerm_mssql_server" "server" {
#   for_each = var.db

#   name                         = each.value.server_name
#   resource_group_name          = each.value.resource_group_name
#   location                     = each.value.location

#   version                      = "12.0"
#   administrator_login          = "sqladmin"
#   administrator_login_password = "P@ssword1234"

#   public_network_access_enabled = false
# }

# resource "azurerm_mssql_database" "db" {
#   for_each = var.db

#   name      = each.value.name
#   server_id = azurerm_mssql_server.server[each.key].id

#   sku_name       = "S0"
#   max_size_gb    = 10
#   zone_redundant = false
# }