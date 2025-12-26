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
    subnet_pe_fed  = string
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
      kubeconfig_b64 = string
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
  
  notification_hub = object({
      namespace_type = string
      sku_name= string
      notification_hub_authorization_rules = map(object({
        name   = string
        manage = bool
        send   = bool
        listen = bool
      }))
      metric_categories             = list(string)
      log_categories                = list(string)
      tags = map(string)
  })

  })
}
