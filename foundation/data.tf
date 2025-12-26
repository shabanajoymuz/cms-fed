data "azurerm_network_ddos_protection_plan" "ddos_protection_plan" {
  provider            = azurerm.conn
  name                = var.inputs.ddos_plan_name
  resource_group_name = var.inputs.conn_hub_networking_rg
}

data "azurerm_log_analytics_workspace" "mgmt" {
  provider            = azurerm.mgmt
  name                = var.inputs.mgmt_log_analytics_name
  resource_group_name = var.inputs.mgmt_log_analytics_rg
}