inputs = {
  default_location = "France Central"
  environment                = "sit"
  resource_prefix            = "cms"
  domain                     = "cms"
  location_code              = "frc"
  instance_number            = "01"
  ##to be updated below#
  conn_hub_networking_rg     = "rg-conn-hub-net-frc-01"
  mgmt_log_analytics_name    = "law-mgmt-frc-01"
  mgmt_log_analytics_rg      = "rg-mgmt-core-frc-01"
  ddos_plan_name             = "ddos-conn-hub-frc-01"
  mgmt_subscription_id       = "655d4e2e-f3f2-466d-b5ab-b73216d93fb2"
  conn_hub_subscription_id   = "87493626-db83-4ae1-95f9-6c41354ce8c7"

  resource_groups = {
    network = {
      name = "rg-cms-fed-net-sit-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "cms-fed"
      host-group     = "sit"
      environment    = "sit"
      owner          = "cms-fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "Resource Group"
    }
    }
    core = {
      name = "rg-cms-core-sit-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "cms-fed"
      host-group     = "sit"
      environment    = "sit"
      owner          = "cms-fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "Resource Group"
    }
    }
    fed-core = {
      name = "rg-fed-core-sit-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "fed"
      host-group     = "sit"
      environment    = "sit"
      owner          = "fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "Resource Group"
    }
    }
  }

  vnet = {
    name              = "vnet-cms-fed-sit-frc-01"
    address_space     = ["10.5.0.0/21"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms-fed"
      host-group     = "sit"
      environment    = "sit"
      owner          = "cms-fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-vnet"
      Role           = "Virtual Network"
    }
    resourcegroupkey = "network"
  }

  subnets = {
    # CMS Private Endpoints
    subnet-pe-cms = {
    name             = "subnet-pe-cms-sit-frc-01"
    address_prefix   = "10.5.5.128/26"
    resourcegroupkey = "network"
  }
    # Fed Private Endpoints
    subnet-pe-fed = {
    name             = "subnet-pe-fed-sit-frc-01"
    address_prefix   = "10.5.5.192/26"
    resourcegroupkey = "network"
  }
    subnet-aks-common = {
      name             = "subnet-aks-cms-sit-frc-01"
      address_prefix   = "10.5.0.0/22"
      resourcegroupkey = "network"
    }
    subnet-appgw-containers = {
    name             = "subnet-appgw-cms-sit-frc-01"
    address_prefix   = "10.5.4.0/24"
    resourcegroupkey = "network"
    subnet_delegation = {
      name = "agfc-delegation"
      service_delegation = {
        name    = "Microsoft.ServiceNetworking/trafficControllers"
        actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
      }
    }
  }
    #CMS-specific Postgres Flexible Server
    subnet-postgres = {
      name             = "subnet-postgres-cms-sit-frc-01"
      address_prefix   = "10.5.5.0/25"
      resourcegroupkey = "network"
      subnet_delegation = {
        name = "postgres-delegation"
        service_delegation = {
          name    = "Microsoft.DBforPostgreSQL/flexibleServers"
          actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
        }
      }
    }
  }

  vm = {
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "sit"
      environment    = "sit"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-vm"
      Role           = "Virtual Machine"
    }

    nsg = {
      nsg_name = "nsg-cms-vmjb-sit-frc-01"
      resourcegroupkey = "core"
      subnet_name = "subnet-aks-cms-sit-frc-01"
      vm_nsg_security_rules = {
        "Allow-RDP-Inbound" = {
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "3389"
          source_address_prefix      = "10.0.1.0/26"
          destination_address_prefix = "10.5.0.0/22"
        }
      }
    }
    nic = {
      nic_name = "nic-cms-vmjb-sit-frc-01"
      resourcegroupkey = "core"
      subnet_name = "subnet-aks-cms-sit-frc-01"
      subnet_key  = "subnet-aks-common"
      ip_config = {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = null
        primary                       = true
      }

    }
    win_vm = {
      vm_name        = "vmcmssitjb01"
      vm_size        = "Standard_D2s_v6"
      admin_username = "azureadmin"
      admin_password = "flvEwUEyfV2dhl5"
      vm_license_type = "Windows_Client"
      resourcegroupkey = "core"
      subnet_name = "subnet-aks-cms-sit-frc-01"
      log_categories    = []
      metric_categories = ["AllMetrics"]
      vm_enable_aad_login = true
      vm_encryption_at_host_enabled = true
    }
  }

  network_watcher = {
    name = "network-watcher-cms-fed-sit-frc-01"
    resourcegroupkey = "network"
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms-fed"
      host-group     = "sit"
      environment    = "sit"
      owner          = "cms-fed"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-networkwatcher"
      Role           = "Network Watcher"
    }

  }

}
