# Storage Account (using the refactored single-responsibility module)
module "storage_account" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/storage/terraform-azure-storageaccount?ref=main"

  storage_account_name                = "stfed${var.inputs.environment}${substr(lower(replace(var.inputs.default_location, " ", "")), 0, 3)}01"
  storage_account_location            = var.inputs.default_location
  storage_account_resource_group_name = data.azurerm_resource_group.fed_core_rg.name
  storage_account_tier                = var.inputs.storage_account.str_acctier #"Standard"
  storage_account_replication_type    = var.inputs.storage_account.str_replication_type #"LRS"
  storage_account_kind                = var.inputs.storage_account.str_kind #"StorageV2"
  storage_account_access_tier         = var.inputs.storage_account.str_access_tier #"Hot"
  storage_account_public_network_access_enabled  = var.inputs.storage_account.str_public_network_access_enabled #"false"

  storage_account_tags = var.inputs.storage_account.tags
}

module "storage_account_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "storage-fed-diag-${var.inputs.environment}"
  resource_id                = module.storage_account.storage_account_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.storage_account.metric_categories
  log_categories_override    = var.inputs.storage_account.log_categories
}

module "storage_private_endpoint"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
    private_endpoint_name                = "pe-fed-${module.storage_account.storage_account_name}"
    private_endpoint_location            = var.inputs.default_location
    private_endpoint_resource_group_name = data.azurerm_resource_group.network_rg.name
    private_endpoint_subnet_id           = data.azurerm_subnet.subnet_pe_fed.id
    private_service_connection_name      = "${module.storage_account.storage_account_name}-private-connection"
    private_connection_resource_id       = module.storage_account.storage_account_id
    subresource_names                    = ["blob"]

    private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [data.azurerm_private_dns_zone.blob_zone.id]
  }
}

module "storage_file_private_endpoint"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
    private_endpoint_name                = "pe-fed-filestorage-${module.storage_account.storage_account_name}"
    private_endpoint_location            = var.inputs.default_location
    private_endpoint_resource_group_name = data.azurerm_resource_group.network_rg.name
    private_endpoint_subnet_id           = data.azurerm_subnet.subnet_pe_fed.id
    private_service_connection_name      = "${module.storage_account.storage_account_name}-filestorage-private-connection"
    private_connection_resource_id       = module.storage_account.storage_account_id
    subresource_names                    = ["file"]

    private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [data.azurerm_private_dns_zone.file_zone.id]
  }
}