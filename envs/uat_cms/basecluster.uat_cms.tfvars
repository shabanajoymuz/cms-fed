inputs = {
  default_location           = "France Central"
  environment                = "uat"
  resource_prefix            = "cms"
  domain                     = "cms"
  location_code              = "frc"
  instance_number            = "01"

#to be updated below#
  mgmt_log_analytics_name    = "law-mgmt-frc-01"
  mgmt_log_analytics_rg      = "rg-mgmt-core-frc-01"
  conn_hub_dns_zone_rg       = "rg-conn-hub-dns-frc-01"
  mgmt_subscription_id       = "655d4e2e-f3f2-466d-b5ab-b73216d93fb2"
  conn_hub_subscription_id   = "87493626-db83-4ae1-95f9-6c41354ce8c7"

  vnet_name = "vnet-cms-uat-frc-01"
  net_rgname = "rg-cms-net-uat-frc-01"
  core_rgname = "rg-cms-core-uat-frc-01"
  aks_subnet_name = "subnet-aks-cms-uat-frc-01"
  acr_name = "registrycmsuatfrc01"
  appgw_subnet_name = "subnet-appgw-cms-uat-frc-01"

  agfc = {
    agfc_name         = "agfc-cms-uat-frc-01"
    alb_identity_name = "azure-alb-identity"
    reader_role_id    = "acdd72a7-3385-48ef-bd42-f606fba81ae7"
    config_mg_role_id = "fbc52c3f-28ad-4303-a892-8a056630b8f1"
    network_contrib_role_id = "4d97b98b-1d4f-4787-a291-c67834d212e7"
    tags = {
      app-owner: "cms"
      environment-type:"uat"
      cloud-platform: "Azure"
      app-name: "cms"
      host-group: "Not Defined"
      k8s-namespace: "cms"
      service-type: "az-appgateway"
    }
  }

  aks = {
    aks_cluster_name        = "aks-cms-uat-frc-01"
    aks_resource_group_key  = "core"
    node_resource_group_key = "aks"
    aks_dns_prefix          = ""
    kubernetes_version      = "1.32.6"
    aks_subnet_key          = "subnet-aks-common"
    private_dns_zone_id     = null
    node_resource_group     = "rg-cms-aks-uat-frc-01"
    log_categories    = ["kube-audit","kube-apiserver","cluster-autoscaler"]
    metric_categories = ["AllMetrics"]


    default_node_pool = {
      name                = "agentpool"
      node_count          = 2
      enable_auto_scaling = false
      min_count           = 1
      max_count           = 3
      vm_size             = "Standard_D2s_v6"
      max_pods            = 110
      os_sku              = "AzureLinux"
      os_disk_size_gb     = 100
      os_disk_type        = "Managed"
      max_surge           = "33%"
      # zone update is immutable, might disrupt the nodes
      zones               = ["1", "2","3"] #keep 3 zones for uat, make it 2 zones for prod
    }
    additional_node_pool = {
      usernp1 = {
        name                = "userpool"
        vm_size             = "Standard_D2s_v6"
        node_count          = 2
        enable_auto_scaling = true
        min_count           = 2
        max_count           = 4
        max_pods            = 30
        os_sku              = "AzureLinux"
        os_disk_size_gb     = 100
        os_disk_type        = "Managed"
        max_surge           = "33%"
        # zone update is immutable, might disrupt the nodes
        zones               = ["1", "2","3"] #keep 3 zones for uat, make it 2 zones for prod
        node_labels = {
          workload = "user"
        }
        node_taints = [
          "dedicated=user:NoSchedule"
        ]
  }}

    network_settings = {
      network_plugin      = "azure"
      network_plugin_mode = "overlay"
      network_policy      = "azure"
      dns_service_ip      = "10.0.0.10"
      service_cidr        = "10.0.0.0/16"
      pod_cidr            = "10.244.0.0/16"
      outbound_type       = "userDefinedRouting"
    }
    
    enable_azure_ad_integration = true
    admin_group_object_ids      = ["c8383bc9-a249-4d15-b4c8-d7e32dc935c5"]
    azure_rbac_enabled          = true

    authorized_ip_ranges = []

    auto_scaler_profile = {
      balance_similar_node_groups        = true
      expander                           = "least-waste"
      max_graceful_termination_sec      = "600"
      max_node_provisioning_time        = "15m"
      max_unready_nodes                 = "3"
      max_unready_percentage            = "45"
      new_pod_scale_up_delay            = "10s"
      scale_down_delay_after_add        = "10m"
      scale_down_delay_after_delete     = "10s"
      scale_down_delay_after_failure    = "3m"
      scan_interval                     = "10s"
      scale_down_unneeded               = "10m"
      scale_down_unready                = "20m"
      scale_down_utilization_threshold = "0.5"
      empty_bulk_delete_max             = "10"
      skip_nodes_with_local_storage     = false
      skip_nodes_with_system_pods       = false
    }

    maintenance_window = {
      allowed = [
        {
          day   = "Saturday"
          hours = [02]
        }
      ]
      not_allowed = [
        {
          start = "2025-12-24T00:00:00Z"
          end   = "2025-12-26T23:59:59Z"
        }
      ]
    }

    common_tags = {
      app-owner: "cms"
      environment-type:"uat"
      cloud-platform: "Azure"
      app-name: "cms"
      host-group: "Not Defined"
      k8s-namespace: "cms"
      service-type: "az-aks"
    }
  }

  udrs = {
    "aks-udr" = {
      tags = {
        app-owner: "cms"
        environment-type:"uat"
        cloud-platform: "Azure"
        app-name: "cms"
        host-group: "Not Defined"
        k8s-namespace: "cms"
        service-type: "az-routetable"
      }
      routes = {
        "default_route" = {
          address_prefix = "0.0.0.0/0"
          next_hop_type  = "VirtualAppliance"
          next_hop_in_ip_address = "10.0.0.4"
        }
      }
    }
  }
}
