module "acr"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/containers/terraform-azure-acr?ref=main"
    acr_name                  = var.inputs.acr.acr_name
    location                  = var.inputs.default_location
    resource_group_name       = data.azurerm_resource_group.fed_core_rg.name
    acr_sku                   = var.inputs.acr.sku 
    acr_public_access_enabled = var.inputs.acr.acr_public_access_enabled #true
    tags = var.inputs.acr.tags

    
}

module "acr_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "acr-${var.inputs.environment}-diag"
  resource_id                = module.acr.acr_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.acr.metric_categories
  log_categories_override    = var.inputs.acr.log_categories
  depends_on = [module.acr]
}

module "acr_private_endpoint"{
    source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
    private_endpoint_name                = "pe-fed-${module.acr.acr_name}"
    private_endpoint_location            = var.inputs.default_location
    private_endpoint_resource_group_name = data.azurerm_resource_group.network_rg.name
    private_endpoint_subnet_id           = data.azurerm_subnet.subnet_pe_fed.id
    private_service_connection_name      = "${module.acr.acr_name}-fed-private-connection"
    private_connection_resource_id       = module.acr.acr_id
    subresource_names                    = ["registry"]

    private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [data.azurerm_private_dns_zone.acr_zone.id]
  }
}