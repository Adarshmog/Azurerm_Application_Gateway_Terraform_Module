resource "azurerm_public_ip" "appgw_pip" {
    name = "${var.name}-pip"
    location = var.location
    resource_group_name = var.resource_group_name
    allocation_method = "Static"
    sku = "Standard"    
    }

    resource "azurerm_application_gateway" "appgw" {
    name                = var.name
    location            = var.location  
    resource_group_name = var.resource_group_name
    sku {
        name     = "Standard_v2"
        tier     = "Standard_v2"
        capacity = 1
    }
    gateway_ip_configuration {
        name      = "appgw-ipconfig"
        subnet_id = var.subnet_id
    }
    frontend_port {
        name = "frontendPort-80"
        port = 80
    }
    frontend_ip_configuration {
        name                 = "appgw-frontendip"
        public_ip_address_id = azurerm_public_ip.appgw_pip.id
    }
    backend_address_pool {
        name = "appgw-backend-pool"
        ip_addresses = var.backend_ip_addresses
    }
    backend_http_settings {
        name                  = "appgw-backend-http-settings"
        cookie_based_affinity = "Disabled"
        port                  = 80
        protocol              = "Http"
        request_timeout       = 20
    }
    http_listener {
        name                           = "appgw-http-listener"
        frontend_ip_configuration_name = "appgw-frontendip"
        frontend_port_name             = "frontendPort-80"
        protocol                       = "Http"
    }
    request_routing_rule {
        name                       = "appgw-routing-rule"
        rule_type                  = "Basic"
        http_listener_name         = "appgw-http-listener"
        backend_address_pool_name  = "appgw-backend-pool"
        backend_http_settings_name = "appgw-backend-http-settings"
        priority = 100
    }
    }
