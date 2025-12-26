inputs = {
  default_location = "France Central"
  environment      = "dev"
  resource_prefix  = "fed"
  domain           = "fed"
  location_code    = "frc"
  instance_number  = "01"

  mgmt_log_analytics_name  = "law-mgmt-frc-01"
  mgmt_log_analytics_rg    = "rg-mgmt-core-frc-01"
  conn_hub_dns_zone_rg     = "rg-conn-hub-dns-frc-01"
  mgmt_subscription_id     = "655d4e2e-f3f2-466d-b5ab-b73216d93fb2"
  conn_hub_subscription_id = "87493626-db83-4ae1-95f9-6c41354ce8c7"

  cmsfed_net_rgname = "rg-cms-fed-net-dev-frc-01"
  fed_core_rgname   = "rg-fed-core-dev-frc-01"
  cmsfed_vnet_name  = "vnet-cms-fed-dev-frc-01"
  subnet_pe_fed     = "subnet-pe-fed-dev-frc-01"

  acr = {
    acr_name                  = "registryfeddevfrc01"
    sku                       = "Premium"
    acr_public_access_enabled = false
    acr_resource_group_key    = "fed-core"
    pe_resource_group_key     = "network"
    pe_subnet_key             = "subnet-pe-fed"
    metric_categories         = ["AllMetrics"]
    log_categories            = ["ContainerRegistryLoginEvents", "ContainerRegistryRepositoryEvents"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "Dev"
      environment    = "Dev"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-acr"
      Role           = "Container registry"
    }
  }

  keyvault = {
    key_vault_name                            = "kv-fed-dev-frc-01"
    kv_resource_group_key                     = "fed_core"
    key_vault_enabled_for_disk_encryption     = true
    key_vault_enabled_for_deployment          = true
    key_vault_enabled_for_template_deployment = true
    key_vault_soft_delete_retention_days      = 90
    key_vault_purge_protection_enabled        = true
    sku                                       = "standard"
    key_vault_public_network_access_enabled   = false
    key_vault_enable_rbac_authorization       = true
    pe_resource_group_key                     = "network"
    pe_subnet_key                             = "subnet-pe-fed"
    log_categories                            = ["AuditEvent"]
    metric_categories                         = ["AllMetrics"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "fed"
      host-group     = "Dev"
      environment    = "Dev"
      owner          = "fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-keyvault"
      Role           = "keyvault"
    }
    kubeconfig_b64 = "YXBpVmVyc2lvbjogdjENCmNsdXN0ZXJzOg0KLSBjbHVzdGVyOg0KICAgIGNlcnRpZmljYXRlLWF1dGhvcml0eS1kYXRhOiBMUzB0TFMxQ1JVZEpUaUJEUlZKVVNVWkpRMEZVUlMwdExTMHRDazFKU1VVMlJFTkRRWFJEWjBGM1NVSkJaMGxSUjFSTlQyeGllR3BCVEZKRFNrSjFjemQ0Vm10T2FrRk9RbWRyY1docmFVYzVkekJDUVZGelJrRkVRVTRLVFZGemQwTlJXVVJXVVZGRVJYZEthbGxVUVdkR2R6QjVUbFJCTkUxRVVYaE5WRWwzVFhwV1lVZEJPSGxOUkZVeFRVUm5kMDVFUlhoTmVrRjZUbFp2ZHdwRVZFVk1UVUZyUjBFeFZVVkJlRTFEV1RKRmQyZG5TV2xOUVRCSFExTnhSMU5KWWpORVVVVkNRVkZWUVVFMFNVTkVkMEYzWjJkSlMwRnZTVU5CVVVSTENtVnpLMFZJTDAwM2FpOXZjVEpFUjFNeUt6UlVNSGRWY2pCV2JVSk9UbUowYVcxSlJVUnJlWFF3YkVwS1dsQllObUo2Vm01dFNrTkhRa2hzY2poT1VUZ0tUbGN2TUcxb05UWnFPVkJYU0docFZHMXpWak0yWmtoTk9WVkxNbmxvTmpsc0wxUkhURU5tVVhrNVJXaHZXSEE0WW1kRFVHRTJjMjFQY2pKTWFtSjBOZ29yY0V0bWNHaHhTV2hNUWk5S1MxZFBLemxwZFhsb1YwNU5OelpQUjI1a1EydFFLMGRqTDFSMWVYWk1kbFpOWWxCckwwZGtUVGMySzBVMVFra3dWR1FyQ2pablZXbFJjVGQyZG5SRlYzQXJUWGRwY0c1M1prZzNNV2htWkVNd0szcHBVaTl5VkZwUFVWaEpPVUZFZWpGTVRqTnlRVXhVY0hwc1kwZGtaMGhQWVhBS1dHdGFWbWRvZEhBNGJYbHRURkZxVUhwMkt6UTBTRTVYYVhORmJUQnFhbVI0VVZWTFJqZzFVVUpDUzFGdllUbFlVRXhYYzBrM2JYaE1iakE0UmxONFVRbzNNVGt3WldwTlJEaE1hbnB5YmtjNVNsZGlhRGRTZVd0dFFUaFdNVGRNVkhoaFl6ZHlWVmh6YVdKWVRVbHRUVVJGWXpSU2QzVjVjRVpQUldGMVdIWnlDblIyY21wd1pXSXdNRlZyZW0xVVpWaEtORzEwVFhacllWQXhPRU5WVWt0M1RuazROVTlaSzJ0MUswd3hjakZ3TTA0eFVFTklOMWgzVEd4SGRWVlpNRUlLUTNKME1XdElVMUpwUzBwaVZuTnhUa3hpUTFWS1lsQnlTMnhWVVRkV1MxbEliRlZaU2l0dWFYVXhXSFZvUVhGVloybDNOR1ZDZW5FM1QwWktkVTkxY2dwbVVsWnBOQ3RFU0ZWRmQwWXlRV0ZYVVd0b1Z6aFljMk12TTI1T1ZFMUZZM0Y2TlZwdlYzZG1aRGRzSzNWWFkxWkllVlpxZERncmNFTjFlWGN6ZUc5TkNubENZbTlsVjB0TFVHWnRaazFUVkhwNGJHOVBjMHROVjJ4NFNrcFhlVUZGWjNGQ2QxRTVlRlJOUkdwb2RVWkRPVTVQZDFCS1lreEdLM0YyWXpCclRUY0tZVTFsUTNoaVpIZEhRVzF5YUdOUGNtNDRaRFU1UnpFM09DdFRXRms1UVc0d2JteFdRbFJOVldSM1NVUkJVVUZDYnpCSmQxRkVRVTlDWjA1V1NGRTRRZ3BCWmpoRlFrRk5RMEZ4VVhkRWQxbEVWbEl3VkVGUlNDOUNRVlYzUVhkRlFpOTZRV1JDWjA1V1NGRTBSVVpuVVZWdE9VcE9TWE0yYzFVelRuY3hOV2d3Q2xWSVUwVnhRek5MV0V0dmQwUlJXVXBMYjFwSmFIWmpUa0ZSUlV4Q1VVRkVaMmRKUWtGS1NXTkxabFpqVVZsc1dVUXlTU3N3ZUhCa2FsSnRibUZWVG5BS2NUVXZXVVpFTmtWWFQyOXNaVU5vZFhacGNDOXhWekVyU1hoQ1R6azJWRTgzTmxBcllrWnBOR0ZHTVU5d2JUbEpSRlppWW1rdmVtc3dLMms1VW1GNmF3cDRlbnBrZGxGVFMxcGliVVoxWkcxeGRsZGpiMlpHYzBaa05uQlBPVmRFTTIxbFluUk1lbTk1VURJcmVIcFRZVFpxZGxKUVltWm9WRGhJU0VORlFraHJDbEI0WjBGUVlUVnhaVkpST0RaV1VWbGFhSGcwYlZwd1NrUTJjbXg0TVZGUVFtSjJValppYmtoMVUwdG5kR1p4U0VoRlNHbFhUakZGWlU1RGFGb3ZhR3NLY2tVemFVeEJNVWx0UW5WS09GVndORGh4UzJ4V2FUQkVXR3RUWTJ0WGQyRmFRMlp1WlhGQ1R6VjNVVUpVVWxZMFVtRm1iSFpNYW1OMlYwWkNSMVIyUlFwS01Ua3JNV2N3ZUU1bk1uaFhSSGMyVWpjNFV6Y3lRWFI0Tml0SWJTOUljMHAxYUhsemMxbFhOWEkwTVV3NVpsWXJRaTlWTmpSNFNITTBaRFpWSzB3eENuRjNWMUEwT0dsTVRHZHNhakJJVFRaalMxRlpWbTB2TVcxbVVuTkNLMGx5UTNKWFdtdEdhRkV2Vm1SVllXRmxSR0ptVG0xUWRsUmFZelJTYjI1WUswb0tWeXRsYTA1SlJ6aHpOMlZ0WkRaWlEyUnVVa2syUVZORVYyOWljMEoxVWpSVU5YbDFWSFpMUkRSemRtVnRTREpDVWl0MlZVbGtNM0I0VTAweFJ6Y3hWZ28yVERRNVUwWmtVVFpqZVVaM1RtdzJhVXB3WW5nMVRHeHdNV050Um5GQmNWSktXVlU1WTFadlNVaG9lVkJuZHpsT2VHNUhSaXQzUVZScVJGcG1WM3BpQ2xBMGNXOTJNR3hPVUVaNVl6TkxTR2d3V2xONFZXeGFOVlZUTUhaUldYWkhibkZKWlVsM1pEWXZiRkpxUlU1TVVrNTRRa3d6TjFOT2FTczJSRzlxYjBjS1RrTlBTMHQ2T1dWWFJuZGFhRGxwVWl0all6RnpTVWwzT1hONFNGRjVVMkkxTkdZMGRUQjBUV2hFWlVOak1WWTJlRUZzU1dSeFFVb3hkVTFGSzFwcE1BcFZWM0k1YkZVMlptRnlUbk0wVEV4MENpMHRMUzB0UlU1RUlFTkZVbFJKUmtsRFFWUkZMUzB0TFMwSw0KICAgIHNlcnZlcjogaHR0cHM6Ly9kbnMtYWtzLWNtcy1mZWQtZGV2LWZyYy0wMS1mMHRtdzl5ei5mOGI0Y2ViYS0wNTZkLTRjYmEtYmRjYy00YTg1ZTQzYTUwY2EucHJpdmF0ZWxpbmsuZnJhbmNlY2VudHJhbC5hem1rOHMuaW86NDQzDQogIG5hbWU6IGFrcy1jbXMtZmVkLWRldi1mcmMtMDENCmNvbnRleHRzOg0KLSBjb250ZXh0Og0KICAgIGNsdXN0ZXI6IGFrcy1jbXMtZmVkLWRldi1mcmMtMDENCiAgICB1c2VyOiBjbHVzdGVyVXNlcl9yZy1jbXMtY29yZS1kZXYtZnJjLTAxX2Frcy1jbXMtZmVkLWRldi1mcmMtMDENCiAgbmFtZTogYWtzLWNtcy1mZWQtZGV2LWZyYy0wMQ0KY3VycmVudC1jb250ZXh0OiBha3MtY21zLWZlZC1kZXYtZnJjLTAxDQpraW5kOiBDb25maWcNCnByZWZlcmVuY2VzOiB7fQ0KdXNlcnM6DQotIG5hbWU6IGNsdXN0ZXJVc2VyX3JnLWNtcy1jb3JlLWRldi1mcmMtMDFfYWtzLWNtcy1mZWQtZGV2LWZyYy0wMQ0KICB1c2VyOg0KICAgIGV4ZWM6DQogICAgICBhcGlWZXJzaW9uOiBjbGllbnQuYXV0aGVudGljYXRpb24uazhzLmlvL3YxYmV0YTENCiAgICAgIGFyZ3M6DQogICAgICAtIGdldC10b2tlbg0KICAgICAgLSAtLWVudmlyb25tZW50DQogICAgICAtIEF6dXJlUHVibGljQ2xvdWQNCiAgICAgIC0gLS1zZXJ2ZXItaWQNCiAgICAgIC0gNmRhZTQyZjgtNDM2OC00Njc4LTk0ZmYtMzk2MGUyOGUzNjMwDQogICAgICAtIC0tY2xpZW50LWlkDQogICAgICAtIDgwZmFmOTIwLTE5MDgtNGI1Mi1iNWVmLWE4ZTdiZWRmYzY3YQ0KICAgICAgLSAtLXRlbmFudC1pZA0KICAgICAgLSBlZTVmZGY0NC05MTE4LTRiNGQtYTNiNy05NjdmNmYyYWI4ZDcNCiAgICAgIC0gLS1sb2dpbg0KICAgICAgLSBkZXZpY2Vjb2RlDQogICAgICBjb21tYW5kOiBrdWJlbG9naW4NCiAgICAgIGVudjogbnVsbA0KICAgICAgaW5zdGFsbEhpbnQ6ICcNCg0KICAgICAgICBrdWJlbG9naW4gaXMgbm90IGluc3RhbGxlZCB3aGljaCBpcyByZXF1aXJlZCB0byBjb25uZWN0IHRvIEFBRCBlbmFibGVkIGNsdXN0ZXIuDQoNCg0KICAgICAgICBUbyBsZWFybiBtb3JlLCBwbGVhc2UgZ28gdG8gaHR0cHM6Ly9ha2EubXMvYWtzL2t1YmVsb2dpbg0KDQogICAgICAgICcNCiAgICAgIHByb3ZpZGVDbHVzdGVySW5mbzogZmFsc2UNCg=="
  }

  storage_account = {
    str_resource_group_key            = "fed_core"
    str_acctier                       = "Standard"
    str_replication_type              = "LRS"
    str_kind                          = "StorageV2"
    str_access_tier                   = "Hot"
    str_public_network_access_enabled = false
    log_categories                    = []
    metric_categories                 = ["Transaction"]
    pe_resource_group_key             = "network"
    pe_subnet_key                     = "subnet-pe-fed"
    tags = {
      cloud-platform = "Azure"
      app-name       = "fed"
      host-group     = "Dev"
      environment    = "Dev"
      owner          = "fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-storage"
      Role           = "Storage Account"
    }
  }

  # Notification Hub namespace settings
  notification_hub = {
    namespace_type = "NotificationHub"
    sku_name       = "Standard"
    tags = {
      cloud-platform = "Azure"
      app-name       = "fed"
      host-group     = "Dev"
      environment    = "Dev"
      owner          = "fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-storage"
      Role           = "Notification Hub"
    }
    metric_categories = [
      "AllMetrics"
    ]
    log_categories =["OperationalLogs"]
    # Notification Hub authorization rules
    notification_hub_authorization_rules = {
      send_rule = {
        name   = "SendRule"
        manage = false
        send   = true
        listen = false
      }
      listen_rule = {
        name   = "ListenRule"
        manage = false
        send   = false
        listen = true
      }
      manage_rule = {
        name   = "ManageRule"
        manage = true
        send   = true
        listen = true
      }
    }
  }
}
