module "postgresql_vnet_integrated" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/data/terraform-azure-postgresql?ref=main"

  # PostgreSQL Server configuration
  postgresql_server_name                         = "psql-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}"
  postgresql_server_location                     = var.inputs.default_location
  postgresql_server_resource_group_name          = data.azurerm_resource_group.core_rg.name
  postgresql_server_version                      = var.inputs.postgresql.version 
  postgresql_server_administrator_login          = var.inputs.postgresql.adminusername 
  postgresql_server_administrator_password       = module.kv_secret_postgres_password.secret_value
  postgresql_server_sku_name                     = var.inputs.postgresql.sku_name 
  postgresql_server_storage_mb                   = var.inputs.postgresql.storage_mb 
  postgresql_server_storage_tier                 = var.inputs.postgresql.storage_tier 
  postgresql_server_backup_retention_days        = var.inputs.postgresql.backup_retention_days 
  postgresql_server_geo_redundant_backup_enabled = var.inputs.postgresql.geo_redundant_backup_enabled 
  postgresql_server_zone                         = var.inputs.postgresql.server_zone 

  # VNet integration
  postgresql_server_delegated_subnet_id = data.azurerm_subnet.subnet_psql.id 
  postgresql_server_private_dns_zone_id = data.azurerm_private_dns_zone.postgres_zone.id 

  # High availability configuration
  // postgresql_server_high_availability = null
  postgresql_server_high_availability = {
    mode                      = var.inputs.postgresql.psql_HA_mode 
    standby_availability_zone = var.inputs.postgresql.psql_standby_availability_zone 
  }

  # Maintenance window
  postgresql_server_maintenance_window = {
    day_of_week  = 0 
    start_hour   = 2
    start_minute = 0
  }

  # Azure AD authentication
  postgresql_server_authentication = {
    active_directory_auth_enabled = var.inputs.postgresql.psql_active_directory_auth_enabled #true
    password_auth_enabled         = var.inputs.postgresql.psql_password_auth_enabled #true
    tenant_id                     = data.azurerm_client_config.current.tenant_id
  }

  # Create databases
  postgresql_databases = [
    {
      name      = "testdb"
      collation = "en_US.utf8"
      charset   = "UTF8"
    }
  ]

  # Performance tuning configurations
  postgresql_server_configurations = {
    "max_connections"              = var.inputs.postgresql.server_config.max_connections 
    "shared_buffers"               = var.inputs.postgresql.server_config.shared_buffers 
    "effective_cache_size"         = var.inputs.postgresql.server_config.effective_cache_size 
    "maintenance_work_mem"         = var.inputs.postgresql.server_config.maintenance_work_mem 
    "checkpoint_completion_target" = var.inputs.postgresql.server_config.checkpoint_completion_target 
    "wal_buffers"                  = var.inputs.postgresql.server_config.wal_buffers 
    "default_statistics_target"    = var.inputs.postgresql.server_config.default_statistics_target 
    "random_page_cost"             = var.inputs.postgresql.server_config.random_page_cost 
    "effective_io_concurrency"     = var.inputs.postgresql.server_config.effective_io_concurrency 
    "work_mem"                     = var.inputs.postgresql.server_config.work_mem  
    "min_wal_size"                 = var.inputs.postgresql.server_config.min_wal_size 
    "max_wal_size"                 = var.inputs.postgresql.server_config.max_wal_size 
    "log_min_duration_statement"   = var.inputs.postgresql.server_config.log_min_duration_statement
    "log_line_prefix"              = var.inputs.postgresql.server_config.log_line_prefix 
    "log_checkpoints"              = var.inputs.postgresql.server_config.log_checkpoints 
    "log_connections"              = var.inputs.postgresql.server_config.log_connections 
    "log_disconnections"           = var.inputs.postgresql.server_config.log_disconnections 
    "log_lock_waits"               = var.inputs.postgresql.server_config.log_lock_waits 
    "shared_preload_libraries"     = var.inputs.postgresql.server_config.shared_preload_libraries 
  }

  # Azure AD Administrator
  postgresql_server_ad_administrator = {
    tenant_id      = data.azurerm_client_config.current.tenant_id
    object_id      = var.inputs.postgresql.psql_ad_admin.object_id 
    principal_name = var.inputs.postgresql.psql_ad_admin.principal_name 
    principal_type = var.inputs.postgresql.psql_ad_admin.principal_type 
  }

  postgresql_server_tags = var.inputs.postgresql.tags
}


module "postgres_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "postgresql-${var.inputs.domain}-${var.inputs.environment}-diag"
  resource_id                = module.postgresql_vnet_integrated.postgresql_server_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.postgresql.metric_categories
  log_categories_override    = var.inputs.postgresql.log_categories
  depends_on = [module.acr]
} 

module "psql_nsg" {
  source         = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nsg?ref=main"
  nsg_name       = var.inputs.postgresql.nsg.nsg_name
  location       = var.inputs.default_location
  resource_group_name = data.azurerm_resource_group.core_rg.name
  tags           = var.inputs.postgresql.tags
  subnet_id      = data.azurerm_subnet.subnet_psql.id
  security_rules = var.inputs.postgresql.nsg.psql_nsg_security_rules

}

module "psql_udr" {
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-udr?ref=main"
  for_each                = var.inputs.postgresql.udrs
  udr_name                = "rt-postgres-${var.inputs.environment}-frc-01"
  udr_location            = var.inputs.default_location
  udr_resource_group_name = data.azurerm_resource_group.network_rg.name
  udr_tags                = var.inputs.postgresql.tags
  udr_routes              = try(each.value.routes, {})
  subnet_associations = {
    "psql-subnet" = {
      subnet_id = data.azurerm_subnet.subnet_psql.id
    }
  }
}