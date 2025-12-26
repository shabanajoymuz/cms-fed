# Data sources for tenant ID
data "azurerm_client_config" "current" {}

# Data sources for management services
data "azurerm_log_analytics_workspace" "mgmt" {
  provider            = azurerm.mgmt
  name                = var.inputs.mgmt_log_analytics_name
  resource_group_name = var.inputs.mgmt_log_analytics_rg
}

data "azurerm_resource_group" "fed_core_rg" {
  name = var.inputs.core_rgname 
}
data "azurerm_resource_group" "network_rg" {
  name = var.inputs.net_rgname
}
data "azurerm_subnet" "subnet_pe_fed" {
  name                 = var.inputs.subnet_pe_fed     
  virtual_network_name = var.inputs.vnet_name           
  resource_group_name  = var.inputs.net_rgname     
}


data "azurerm_private_dns_zone" "kv_zone" {
  provider            = azurerm.dns_zone_sub
  name                = "privatelink.vaultcore.azure.net"    
  resource_group_name = var.inputs.conn_hub_dns_zone_rg 
}

data "azurerm_private_dns_zone" "acr_zone" {
  provider            = azurerm.dns_zone_sub
  name                = "privatelink.azurecr.io"
  resource_group_name = var.inputs.conn_hub_dns_zone_rg
}

data "azurerm_private_dns_zone" "blob_zone" {
  provider            = azurerm.dns_zone_sub
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = var.inputs.conn_hub_dns_zone_rg
}

data "azurerm_private_dns_zone" "file_zone" {
  provider            = azurerm.dns_zone_sub
  name                = "privatelink.file.core.windows.net"
  resource_group_name = var.inputs.conn_hub_dns_zone_rg
}





