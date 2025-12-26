inputs = {
  default_location = "France Central"
  environment                = "sbx"
  resource_prefix            = "cms"
  domain                     = "cms"
  location_code              = "frc"
  instance_number            = "01"
  conn_hub_networking_rg     = "rg-conn-hub-net-sbx-frc-01"
  mgmt_log_analytics_name    = "law-mgmt-sbx-frc-01"
  mgmt_log_analytics_rg      = "rg-mgmt-core-sbx-frc-01"
  ddos_plan_name             = "ddos-conn-hub-sbx-frc-01"
  // conn_hub_dns_zone_rg       = "rg-conn-hub-dns-sbx-frc-01"
  mgmt_subscription_id       = "bffb7cf3-e4c8-470b-9489-dd85cd5fd78d"

  resource_groups = {
    network = {
      name = "rg-cms-sbx-net-frc-01-demo"
      tags = {
        Environment = "sbx"
        Createdby   = "terraform"
      }
    }
    core = {
      name = "rg-cms-sbx-core-frc-01-demo"
      tags = {
        Environment = "sbx"
        Createdby   = "terraform"
      }
    }
  
  }

  vnet = {
    name              = "vnet-cms-sbx-frc-01-demo"
    address_space     = ["10.150.0.0/23"]
    tags              = {
      Environment = "sbx"
      Createdby   = "terraform"
    }
    resourcegroupkey = "network"
  }

  subnets = {
    subnet-pe = {
      name             = "subnet-pe-cms-sbx"
      address_prefix   = "10.150.0.0/27"
      resourcegroupkey = "network"
    }
    subnet-aks = {
      name             = "subnet-aks-cms-sbx"
      address_prefix   = "10.150.0.128/25"
      resourcegroupkey = "network"
    }
    subnet-appgw = {
    name             = "subnet-appgw-cms-sbx"
    address_prefix   = "10.150.0.32/27"
    resourcegroupkey = "network"
  }
    subnet-postgres = {
      name             = "subnet-postgres-cms-sbx"
      address_prefix   = "10.150.1.0/24"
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
    // resourcegroupkey = "core"
    tags = {
      Environment = "sbx"
      Createdby   = "terraform"
    }
    // subnet_name = "subnet-aks-cms-sbx"
    nsg = {
      nsg_name = "vm-jumphost-nsg-cms-sbx"
      resourcegroupkey = "core"
      subnet_name = "subnet-aks-cms-sbx"
      vm_nsg_security_rules = {
        "Allow-RDP" = {
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "3389"
          source_address_prefix      = "Internet"
          destination_address_prefix = "*"
        }
      }
    }
    nic = {
      nic_name = "vm-jumphost-nic-cms-sbx"
      resourcegroupkey = "core"
      subnet_name = "subnet-aks-cms-sbx"
      subnet_key  = "subnet-aks"
      ip_config = {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = null
        primary                       = true
      }
    }
    win_vm = {
      vm_name        = "vm-win-cms-sbx"
      vm_size        = "Standard_D2s_v6"
      admin_username = "azureadmin"
      admin_password = "ComplexP@ssw0rd!"
      vm_license_type = "Windows_Client"
      resourcegroupkey = "core"
      subnet_name = "subnet-aks-cms-sbx"
      log_categories    = []
      metric_categories = ["AllMetrics"]
    }
  }

  pip = {
    pip_allocation_method       = "Static"
    pip_sku                     = "Standard"
    pip_ddos_protection_mode    = "Enabled"
    // pip_ddos_protection_plan_id = ""
    tags = {
      Environment = "sbx"
      // Owner       = "infra-team"
      ManagedBy   = "Terraform"
    }
  }

  appgateway = {
    resourcegroupkey   = "network"
    subnet_key         = "subnet-appgw"
    sku_name           = "WAF_v2"
    sku_tier           = "WAF_v2"
    sku_capacity       = 2
    enable_autoscaling = false
    log_categories    = ["ApplicationGatewayAccessLog", "ApplicationGatewayPerformanceLog", "ApplicationGatewayFirewallLog"]
    metric_categories = ["AllMetrics"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "cms"
      host-group     = "SBX"
      environment    = "SBX"
      owner          = "cms"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-appgateway"
      Role           = "Application gateway"
    }
  }

}
