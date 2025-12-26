variable "inputs" {
  description = "varibales for all resources"
  type = object({
    default_location = string
    environment           =string
    resource_prefix       = string
    domain                = string
    location_code         = string
    instance_number       = string
    mgmt_log_analytics_name = string
    mgmt_log_analytics_rg = string
    ddos_plan_name        = string
    mgmt_subscription_id = string
    conn_hub_networking_rg  = string
    conn_hub_subscription_id = string

    resource_groups = map(object({
      name = string
      tags = map(string)
    }))

    vnet = object({
      name             = string
      address_space    = list(string)
      tags             = map(string)
      resourcegroupkey = string
    })

    subnets = map(object({
      name             = string
      address_prefix   = string
      resourcegroupkey = string
      subnet_delegation = optional(object({
        name = string
        service_delegation = object({
          name    = string
          actions = list(string)
        })
      }))
    }))

	  vm = object({
      tags=  map(string)
      nsg = object({
        nsg_name = string
        resourcegroupkey = string
        subnet_name = string 
        vm_nsg_security_rules = map(object({
          priority                   = number
          direction                  = string
          access                     = string
          protocol                   = string
          source_port_range          = string
          destination_port_range     = string
          source_address_prefix      = optional(string)
          destination_address_prefix = optional(string)
          source_address_prefixes      = optional(list(string))
          destination_address_prefixes = optional(list(string))
        })) 
      })
      nic = object({
        nic_name = string
        resourcegroupkey = string
        subnet_name = string
        subnet_key = string
        ip_config = object({
          name                          = string
          private_ip_address_allocation = string
          public_ip_address_id          = any
          primary                       = bool
        })       
      })
      win_vm = object({
        vm_name        = string
        vm_size        = string
        admin_username = string
        admin_password = string
        resourcegroupkey = string
        subnet_name = string 
        vm_license_type=string
        metric_categories             = list(string)
        log_categories                = list(string)
        vm_enable_aad_login = bool
        vm_encryption_at_host_enabled = bool
        // sensitive = true
      })
      
    })


    network_watcher = object({
      name = string
      resourcegroupkey = string
      tags = map(string)
    })
})
}