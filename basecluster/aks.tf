

module "aks" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/containers/terraform-azure-aks?ref=main"

  aks_cluster_name               = var.inputs.aks.aks_cluster_name
  location                       = var.inputs.default_location
  resource_group_name            = data.azurerm_resource_group.core_rg.name
  node_resource_group            = "rg-${var.inputs.domain}-aks-${var.inputs.environment}-${var.inputs.location_code}-01"  
  private_dns_zone_id            = data.azurerm_private_dns_zone.aks_zone.id
  private_cluster_public_fqdn_enabled = true
  acr_id                         = data.azurerm_container_registry.acr.id
  key_vault_id                   = data.azurerm_key_vault.kv.id
  

  kubernetes_version            = var.inputs.aks.kubernetes_version
  aks_subnet_id                 = data.azurerm_subnet.subnet_aks.id
  default_node_pool             = var.inputs.aks.default_node_pool
  additional_node_pool          = var.inputs.aks.additional_node_pool
  appgw_subnet_id               = data.azurerm_subnet.subnet_appgw.id
  vnet_id                       = data.azurerm_virtual_network.vnet.id
  network_plugin                = var.inputs.aks.network_settings.network_plugin
  network_plugin_mode           = var.inputs.aks.network_settings.network_plugin_mode
  network_policy                = var.inputs.aks.network_settings.network_policy
  dns_service_ip                = var.inputs.aks.network_settings.dns_service_ip
  service_cidr                  = var.inputs.aks.network_settings.service_cidr
  pod_cidr                      = var.inputs.aks.network_settings.pod_cidr
  outbound_type                 = var.inputs.aks.network_settings.outbound_type
  log_analytics_workspace_id    = data.azurerm_log_analytics_workspace.mgmt.id

  enable_azure_ad_integration  = var.inputs.aks.enable_azure_ad_integration
  tenant_id                    = data.azurerm_client_config.current.tenant_id
  admin_group_object_ids       = var.inputs.aks.admin_group_object_ids
  azure_rbac_enabled           = var.inputs.aks.azure_rbac_enabled
  authorized_ip_ranges         = var.inputs.aks.authorized_ip_ranges
  auto_scaler_profile          = var.inputs.aks.auto_scaler_profile
  maintenance_window           = var.inputs.aks.maintenance_window

  tags = var.inputs.aks.common_tags
}

module "aks_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "aks-${var.inputs.domain}-${var.inputs.environment}-diag"
  resource_id                = module.aks.aks_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.aks.metric_categories
  log_categories_override    = var.inputs.aks.log_categories
  depends_on = [module.aks]
}