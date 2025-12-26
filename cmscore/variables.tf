variable "inputs" {
  
  type = object({
    default_location      = string
    environment           =string
    resource_prefix       = string
    domain                = string
    location_code         = string
    instance_number       = string
    mgmt_log_analytics_name = string
    mgmt_log_analytics_rg = string
    conn_hub_dns_zone_rg  = string
    mgmt_subscription_id = string
    conn_hub_subscription_id = string
    net_rgname = string
    core_rgname = string
    pe_subnet_name = string
    cms_psql_subnet_name = string
    vnet_name = string


    acr = object({
      acr_name                  = string
      sku                       = string
      acr_public_access_enabled     = bool
      acr_resource_group_key = string
      pe_resource_group_key = string
      pe_subnet_key       = string
      metric_categories             = list(string)
      log_categories                = list(string)
      tags = map(string)
    })

    keyvault = object({
      key_vault_name                        = string
      kv_resource_group_key                = string
      key_vault_enabled_for_disk_encryption     = bool
      key_vault_enabled_for_deployment          = bool
      key_vault_enabled_for_template_deployment = bool
      key_vault_soft_delete_retention_days      = number
      key_vault_purge_protection_enabled        = bool
      sku                                   = string
      key_vault_public_network_access_enabled = bool
      key_vault_enable_rbac_authorization     = bool
      pe_resource_group_key                   = string
      pe_subnet_key                           = string
      metric_categories             = list(string)
      log_categories                = list(string)
      tags = map(string)
      // nacl_vnet_id = string
    })

    storage_account = object({
      str_resource_group_key         = string
      str_acctier                    = string
      str_replication_type           = string
      str_kind                       = string
      str_access_tier                = string
      str_public_network_access_enabled = bool
      metric_categories             = list(string)
      log_categories                = list(string)
      pe_resource_group_key        = string
      pe_subnet_key                = string
      tags = map(string)
    })

    postgresql = object({
      version                            = string
      adminusername                      = string
      adminpassword                      = string
      sku_name                           = string
      storage_mb                         = number
      storage_tier                       = string
      backup_retention_days              = number
      geo_redundant_backup_enabled       = bool
      server_zone                        = string
      psql_subnet_key                    = string
      psql_HA_mode                       = optional(string)
      psql_standby_availability_zone     = optional(string)
      psql_active_directory_auth_enabled = bool
      psql_password_auth_enabled         = bool
      pe_resource_group_key              = string
      pe_subnet_key                      = string
      psql_resource_group_key            = string
      metric_categories             = list(string)
      log_categories                = list(string)
      tags                               = map(string)

      server_config = object({
        max_connections              = string
        shared_buffers               = string
        effective_cache_size         = string
        maintenance_work_mem         = string
        checkpoint_completion_target = string
        wal_buffers                  = string
        default_statistics_target    = string
        random_page_cost             = string
        effective_io_concurrency     = string
        work_mem                     = string
        min_wal_size                 = string
        max_wal_size                 = string
        log_min_duration_statement   = string
        log_line_prefix              = string
        log_checkpoints              = string
        log_connections              = string
        log_disconnections           = string
        log_lock_waits               = string
        shared_preload_libraries     = string
      })

      psql_ad_admin = object({
        object_id                    = string
        principal_name               = string
        principal_type               = string
      })

      nsg = object({
        nsg_name = string
        resourcegroupkey = string
        subnet_name = string 
        psql_nsg_security_rules = map(object({
          priority                   = number
          direction                  = string
          access                     = string
          protocol                   = string
          source_port_range          = string
          destination_port_range     = string
          source_address_prefixes      = list(string)
          destination_address_prefix = string
        })) 
      })
      udrs = map(object({
        routes = optional(map(object({
          address_prefix         = string
          next_hop_type          = string
          next_hop_in_ip_address = optional(string)
        })))
      }))
    })
      
    
  })
}
