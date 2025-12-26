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
      cmscore = {
        backend_rg_name         = "rg-sbx-devops-frc-01"
        backend_str_acc_name    = "devopsblobstsbx01"
        backend_container_name  = "tfstatesbx"
        backend_tfstate_key     = "CMS-FED/sandbox/cmscore.tfstate"
      }
    }


  aks = {
    aks_cluster_name        = "cms-aks-sbx-frc-demo"
    aks_resource_group_key  = "core"
    node_resource_group_key = "aks"
    aks_dns_prefix          = ""
    kubernetes_version      = "1.32.5"
    aks_subnet_key          = "subnet-aks"
    private_dns_zone_id     = null
    // k8s_namespace           = "cms"
    log_categories    = ["kube-audit","kube-apiserver","cluster-autoscaler"]
    metric_categories = ["AllMetrics"]
    default_node_pool = {
      name                = "agentpool"
      node_count          = 2
      enable_auto_scaling = false
      min_count           = 2
      max_count           = 4
      vm_size             = "Standard_D2s_v6"
      max_pods            = 110
      os_disk_size_gb     = 100
      os_disk_type        = "Managed"
      max_surge           = "33%"
    }
    additional_node_pool = {
      usernp1 = {
        name                = "userpool"
        vm_size             = "Standard_D2s_v6"
        node_count          = 1
        enable_auto_scaling = false
        min_count           = 1
        max_count           = 3
        max_pods            = 30
        os_disk_size_gb     = 100
        os_disk_type        = "Managed"
        max_surge           = "33%"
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
      outbound_type       = "loadBalancer"
    }
    // kube_config = {
    //     host                   = ""
    //     client_certificate     = ""
    //     client_key             = ""
    //     cluster_ca_certificate = ""
    //   }
    enable_azure_ad_integration = true
    admin_group_object_ids      = ["0e4615ab-82d0-4d0e-9bcd-d06afc8561fd"]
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
      app-owner: ""
      environment-type:"sbx"
      cloud-platform: "Azure"
      app-name: ""
      host-group: "cms-aks-sbx-frc-demo-01"
      k8s-namespace: "cms, fed"
      service-type: "az-aks"
    }
  }
}
