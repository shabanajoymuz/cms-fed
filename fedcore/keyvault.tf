module "keyvault"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/security/terraform-azure-keyvault?ref=main"

  # Required variables
    key_vault_name                = var.inputs.keyvault.key_vault_name
    key_vault_location            = var.inputs.default_location
    key_vault_tenant_id           = data.azurerm_client_config.current.tenant_id
    key_vault_resource_group_name = data.azurerm_resource_group.fed_core_rg.name

    # Optional variables
    key_vault_enabled_for_disk_encryption     = var.inputs.keyvault.key_vault_enabled_for_disk_encryption #true
    key_vault_enabled_for_deployment          = var.inputs.keyvault.key_vault_enabled_for_deployment #true
    key_vault_enabled_for_template_deployment = var.inputs.keyvault.key_vault_enabled_for_template_deployment #true
    key_vault_soft_delete_retention_days      = var.inputs.keyvault.key_vault_soft_delete_retention_days #90
    key_vault_purge_protection_enabled        = var.inputs.keyvault.key_vault_purge_protection_enabled #false
    key_vault_sku_name                        = var.inputs.keyvault.sku #"standard"
    key_vault_public_network_access_enabled   = var.inputs.keyvault.key_vault_public_network_access_enabled #false
    key_vault_enable_rbac_authorization       = var.inputs.keyvault.key_vault_enable_rbac_authorization #tru
      # Network ACLs
  #   key_vault_network_acls = {
  #       bypass         = "AzureServices"
  #       default_action = "Deny"
  #       virtual_network_subnet_ids = [
  #         "/subscriptions/bffb7cf3-e4c8-470b-9489-dd85cd5fd78d/resourceGroups/rg-sbx-devops-frc-01/providers/Microsoft.Network/virtualNetworks/vnet-sbx-devops-frc-01-vnet/subnets/default"
  #   ]
  # }

    # Tags
    key_vault_tags = var.inputs.keyvault.tags
}

# # Diagnostic settings configuration
module "keyvault_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "keyvault-${var.inputs.environment}-diag"
  resource_id                = module.keyvault.key_vault_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.keyvault.metric_categories
  log_categories_override    = var.inputs.keyvault.log_categories
  depends_on = [module.keyvault]
}


module "kv_private_endpoint"{
    source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
    private_endpoint_name                = "pe-fed-${module.keyvault.key_vault_name}"
    private_endpoint_location            = var.inputs.default_location
    private_endpoint_resource_group_name = data.azurerm_resource_group.network_rg.name
    private_endpoint_subnet_id           = data.azurerm_subnet.subnet_pe_fed.id
    private_service_connection_name      = "${module.keyvault.key_vault_name}-fed-private-connection"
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




