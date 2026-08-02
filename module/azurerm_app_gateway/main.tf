resource "azurerm_application_gateway" "apps" {
    for_each = var.app
    name                = each.value.name
    resource_group_name = each.value.resource_group_name
    location            = each.value.location
    sku {
        name     = "Standard_v2"
        tier     = "Standard_v2"

        capacity = 2
    }

gateway_ip_configuration {
  name = "gateway"
  subnet_id = data.azurerm_subnet.subnet[each.key].id
}
 frontend_port {
    name = "http-port"
    port = 80
  }

   frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = data.azurerm_public_ip.pipd[each.key].id
    }
    backend_address_pool {
    name = "backend-pool"

    ip_addresses = [
      data.azurerm_network_interface.nics1[each.key].private_ip_address,
      data.azurerm_network_interface.nics2[each.key].private_ip_address ]
      }


  backend_http_settings {
    name                  = "http-setting"
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
  }

  http_listener {
    name                           = "listener"
    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "http-port"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "rule1"
    priority                   = 100
    rule_type                  = "Basic"
    http_listener_name         = "listener"
    backend_address_pool_name  = "backend-pool"
    backend_http_settings_name = "http-setting"
  }
}


data "azurerm_subnet" "subnet" {
    for_each = var.app
    name                 = each.value.subnet_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
}

data "azurerm_public_ip" "pipd" {
    for_each = var.app
    name                = each.value.public_ip_name
    resource_group_name = each.value.resource_group_name
  
}

data "azurerm_network_interface" "nics1" {
    for_each = var.app
    name                = each.value.network_interface_name
    resource_group_name = each.value.resource_group_name
}

data "azurerm_network_interface" "nics2" {
    for_each = var.app
    name                = each.value.network_interface_name1
    resource_group_name = each.value.resource_group_name
}