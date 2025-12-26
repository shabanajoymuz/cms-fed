module "keyvault"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/security/terraform-azure-keyvault?ref=main"

  # Required variables
    key_vault_name                = var.inputs.keyvault.key_vault_name
    key_vault_location            = var.inputs.default_location
    key_vault_tenant_id           = data.azurerm_client_config.current.tenant_id
    key_vault_resource_group_name = data.azurerm_resource_group.core_rg.name

    # Optional variables
    key_vault_enabled_for_disk_encryption     = var.inputs.keyvault.key_vault_enabled_for_disk_encryption 
    key_vault_enabled_for_deployment          = var.inputs.keyvault.key_vault_enabled_for_deployment 
    key_vault_enabled_for_template_deployment = var.inputs.keyvault.key_vault_enabled_for_template_deployment 
    key_vault_soft_delete_retention_days      = var.inputs.keyvault.key_vault_soft_delete_retention_days 
    key_vault_purge_protection_enabled        = var.inputs.keyvault.key_vault_purge_protection_enabled 
    key_vault_sku_name                        = var.inputs.keyvault.sku #"standard"
    key_vault_public_network_access_enabled   = var.inputs.keyvault.key_vault_public_network_access_enabled 
    key_vault_enable_rbac_authorization       = var.inputs.keyvault.key_vault_enable_rbac_authorization 

    # Tags
    key_vault_tags = var.inputs.keyvault.tags
 
}

# # Diagnostic settings configuration
module "keyvault_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "keyvault-${var.inputs.domain}-${var.inputs.environment}-diag"
  resource_id                = module.keyvault.key_vault_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.keyvault.metric_categories
  log_categories_override    = var.inputs.keyvault.log_categories
  depends_on = [module.keyvault]
}


module "kv_private_endpoint"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
    private_endpoint_name                = "pe-${module.keyvault.key_vault_name}"
    private_endpoint_location            = var.inputs.default_location
    private_endpoint_resource_group_name = data.azurerm_resource_group.network_rg.name
    private_endpoint_subnet_id           = data.azurerm_subnet.subnet_pe.id
    private_service_connection_name      = "${module.keyvault.key_vault_name}-private-connection"
    private_connection_resource_id       = module.keyvault.key_vault_id
    subresource_names                    = ["vault"]

    private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [data.azurerm_private_dns_zone.kv_zone.id]
  }
}


# Assign Key Vault Administrator role to current Service Principal
resource "azurerm_role_assignment" "kv_admin" {
  scope                = module.keyvault.key_vault_id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
 
  depends_on = [module.keyvault]
}

# Generate a random password for PostgreSQL
resource "random_password" "postgres_password" {
  length  = 16
  special = true
  upper   = true
  lower   = true
  numeric = true
 
  # Ensure we don't use characters that might cause issues
  override_special = "!@#$%&*()-_=+[]{}|;:,.<>?"
}

# PostgreSQL database credentials

module "kv_secret_postgres_username"{
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/security/terraform-azure-keyvaultsecret?ref=main"
  secret_name         = "postgresql-username"
  secret_value        = var.inputs.postgresql.adminusername
  secret_key_vault_id = module.keyvault.key_vault_id
 
  depends_on = [azurerm_role_assignment.kv_admin, module.keyvault]

}
module "kv_secret_postgres_password"{
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/security/terraform-azure-keyvaultsecret?ref=main"
  secret_name         = "postgresql-password"
  secret_value        = random_password.postgres_password.result
  secret_key_vault_id = module.keyvault.key_vault_id
 
  depends_on = [azurerm_role_assignment.kv_admin, module.keyvault]

}
 