# Data sources for tenant ID
data "azurerm_client_config" "current" {}

# Data sources for management services
data "azurerm_log_analytics_workspace" "mgmt" {
  provider            = azurerm.mgmt
  name                = var.inputs.mgmt_log_analytics_name
  resource_group_name = var.inputs.mgmt_log_analytics_rg
}

data "azurerm_resource_group" "core_rg" {
  name = var.inputs.core_rgname 
}
data "azurerm_resource_group" "network_rg" {
  name = var.inputs.net_rgname 
}
data "azurerm_virtual_network" "vnet" {
  name                = var.inputs.vnet_name
  resource_group_name = var.inputs.net_rgname
}
data "azurerm_subnet" "subnet_aks" {
  name                 = var.inputs.aks_subnet_name 
  virtual_network_name = var.inputs.vnet_name           
  resource_group_name  = var.inputs.net_rgname
}

data "azurerm_subnet" "subnet_appgw" {
  name                 = var.inputs.appgw_subnet_name    
  virtual_network_name = var.inputs.vnet_name           
  resource_group_name  = var.inputs.net_rgname     
}

data "azurerm_container_registry" "acr" {
  name                =  var.inputs.acr_name
  resource_group_name = var.inputs.core_rgname
}

data "azurerm_private_dns_zone" "aks_zone" {
  provider            = azurerm.dns_zone_sub
  name                = "privatelink.francecentral.azmk8s.io"    
  resource_group_name = var.inputs.conn_hub_dns_zone_rg 
}

data "azurerm_key_vault" "kv" {
  provider            = azurerm.mgmt
  name                = "kv-mgmt-core-frc-01"
  resource_group_name = "rg-mgmt-core-frc-01"

}
