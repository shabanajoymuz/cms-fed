inputs = {
  default_location           = "France Central"
  environment                = "sbx"
  resource_prefix            = "cms"
  domain                     = "cms"
  location_code              = "frc"
  instance_number            = "01"
  mgmt_log_analytics_name    = "law-mgmt-sbx-frc-01"
  mgmt_log_analytics_rg      = "rg-mgmt-core-sbx-frc-01"
  conn_hub_dns_zone_rg       = "rg-conn-hub-dns-sbx-frc-01"
  mgmt_subscription_id       = "bffb7cf3-e4c8-470b-9489-dd85cd5fd78d"
  conn_hub_subscription_id   = "bffb7cf3-e4c8-470b-9489-dd85cd5fd78d"

  terraform_remote_state ={
      foundation = {
        backend_rg_name         = "rg-sbx-devops-frc-01"
        backend_str_acc_name    = "devopsblobstsbx01"
        backend_container_name  = "tfstatesbx"
        backend_tfstate_key     = "CMS-FED/sandbox/foundation.tfstate"
      }
  }

  acr = {
    acr_name                = "registrycmssbxfrc01"
    sku                     = "Premium"
    acr_public_access_enabled   = true
    acr_resource_group_key  = "core"
    pe_resource_group_key   = "network"
    pe_subnet_key           = "subnet-pe"
    metric_categories = ["AllMetrics"]
    log_categories    = ["ContainerRegistryLoginEvents", "ContainerRegistryRepositoryEvents"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-acr"
      Role           = "Container registry"
    }

  }

  keyvault = {
    key_vault_name                           = "akv-cms-sbx-frc-01"
    kv_resource_group_key                   = "core"
    key_vault_enabled_for_disk_encryption   = true
    key_vault_enabled_for_deployment        = true
    key_vault_enabled_for_template_deployment = true
    key_vault_soft_delete_retention_days    = 90
    key_vault_purge_protection_enabled      = false
    sku                                      = "standard"
    key_vault_public_network_access_enabled = false
    key_vault_enable_rbac_authorization     = true
    pe_resource_group_key                   = "network"
    pe_subnet_key                           = "subnet-pe"
    log_categories    = ["AuditEvent"]
    metric_categories = ["AllMetrics"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-keyvault"
      Role           = "keyvault"
    }
  }

  storage_account = {
    str_resource_group_key             = "core"
    str_acctier                        = "Standard"
    str_replication_type               = "LRS"
    str_kind                           = "StorageV2"
    str_access_tier                    = "Hot"
    str_public_network_access_enabled = false
    log_categories                = []
    metric_categories             = ["Transaction"]
    pe_resource_group_key             = "network"
    pe_subnet_key                     = "subnet-pe"
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-storage"
      Role           = "Storage Account"
    }
  }

  postgresql = {
    version                      = "16"
    adminusername                = "postgresadmin"
    adminpassword                = "PczpbqSmMOE7jcF#"
    sku_name                     = "GP_Standard_D4s_v3"
    storage_mb                   = 131072
    storage_tier                 = "P20"
    backup_retention_days        = 35
    geo_redundant_backup_enabled = true
    server_zone                  = "1"
    psql_subnet_key              = "subnet-postgres"
    psql_HA_mode                 = "ZoneRedundant"
    psql_standby_availability_zone = "2"
    psql_active_directory_auth_enabled = true
    psql_password_auth_enabled         = true
    psql_resource_group_key       = "core"
    pe_resource_group_key         = "network"
    pe_subnet_key                 = "subnet-pe"
    log_categories                = ["PostgreSQLLogs"]
    metric_categories             = ["AllMetrics"]
	  tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-postgresql"
      Role           = "Postgresql"
    }

    server_config = {
      max_connections              = "200"
      shared_buffers               = "256"
      effective_cache_size         = "1"
      maintenance_work_mem         = "1024"
      checkpoint_completion_target = "0.9"
      wal_buffers                  = "16"
      default_statistics_target    = "100"
      random_page_cost             = "1.1"
      effective_io_concurrency     = "200"
      work_mem                     = "4096"
      min_wal_size                 = "32"
      max_wal_size                 = "32"
      log_min_duration_statement   = "1000"
      log_line_prefix              = "%t [%p]: [%l-1] user=%u,db=%d,app=%a,client=%h "
      log_checkpoints              = "on"
      log_connections              = "on"
      log_disconnections           = "on"
      log_lock_waits               = "on"
      shared_preload_libraries     = "pg_stat_statements"
    }

    psql_ad_admin ={
        object_id                    = "c8383bc9-a249-4d15-b4c8-d7e32dc935c5"
        principal_name               = "stefan.lombard@2GTHR.onmicrosoft.com"
        principal_type               = "User"
      }

    
  }
}
