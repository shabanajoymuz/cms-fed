variable "inputs" {

  type = object({
    default_location = string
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

    vnet_name = string
    net_rgname = string
    core_rgname = string
    aks_subnet_name = string
    acr_name = string
    appgw_subnet_name = string

    agfc = object({
      agfc_name                = string
      alb_identity_name        = string
      reader_role_id           = string
      config_mg_role_id        = string
      network_contrib_role_id  = string
      tags = map(string)
    })
    udrs = map(object({
      routes = optional(map(object({
        address_prefix         = string
        next_hop_type          = string
        next_hop_in_ip_address = optional(string)
      })))
      tags = map(string)
    }))
    aks = object({
      aks_cluster_name                = string
      aks_resource_group_key         = string
      aks_dns_prefix                 = string
      kubernetes_version             = string
      aks_subnet_key                 = string
      private_dns_zone_id            = string
      node_resource_group            = string
      metric_categories             = list(string)
      log_categories                = list(string)       
      default_node_pool = object({
        name                = string
        node_count          = optional(number)
        enable_auto_scaling = bool
        min_count           = optional(number)
        max_count           = optional(number)
        vm_size             = string
        max_pods            = number
        os_sku              = string
        os_disk_size_gb     = number
        os_disk_type        = string
        max_surge           = string
        zones               = list(string)
      })

      additional_node_pool = map(object({
        name                = string
        vm_size             = string
        node_count          = optional(number)
        enable_auto_scaling = bool
        min_count           = optional(number)
        max_count           = optional(number)
        max_pods            = optional(number)
        os_sku              = string
        os_disk_size_gb     = optional(number)
        os_disk_type        = optional(string)
        max_surge           = optional(string)
        node_labels         = optional(map(string))
        node_taints         = optional(list(string))
        zones               = list(string)
}))


      network_settings = object({
        network_plugin      = string
        network_plugin_mode = string
        network_policy      = string
        dns_service_ip      = string
        service_cidr        = string
        pod_cidr            = string
        outbound_type       = string
      })
      
      enable_azure_ad_integration = bool
      admin_group_object_ids      = list(string)
      azure_rbac_enabled          = bool

      authorized_ip_ranges        = list(string)
      auto_scaler_profile         = any
      maintenance_window          = any
      common_tags                 = map(string)
    })
  })
}
