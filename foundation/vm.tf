module "vm_nsg" {
  source         = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nsg?ref=main"
  nsg_name       = var.inputs.vm.nsg.nsg_name
  location       = var.inputs.default_location
  resource_group_name = module.resource_groups[var.inputs.vm.nsg.resourcegroupkey].name
  tags           = var.inputs.vm.tags
  subnet_id = module.subnets[var.inputs.vm.nic.subnet_key].id
  security_rules = var.inputs.vm.nsg.vm_nsg_security_rules
  depends_on = [module.subnets]
 
}


module "vm_nic" {
  source        = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nic?ref=main"
  nic_name      = var.inputs.vm.nic.nic_name
  nic_location      = var.inputs.default_location
  nic_resource_group_name = module.resource_groups[var.inputs.vm.nic.resourcegroupkey].name
  nic_tags          = var.inputs.vm.tags
  nic_ip_configurations = [
    {
      name                          = var.inputs.vm.nic.ip_config.name #"ipconfig1"
      private_ip_address_allocation = var.inputs.vm.nic.ip_config.private_ip_address_allocation #"Dynamic"
      public_ip_address_id          = var.inputs.vm.nic.ip_config.public_ip_address_id #null
      primary                       = var.inputs.vm.nic.ip_config.primary #true
      subnet_id                     = module.subnets[var.inputs.vm.nic.subnet_key].id
    }
  ]
}

module "vm" {
  source                   = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/compute/terraform-azure-windows-vm?ref=main"
  vm_name                  = var.inputs.vm.win_vm.vm_name
  vm_location              = var.inputs.default_location
  vm_resource_group_name      =  module.resource_groups[var.inputs.vm.win_vm.resourcegroupkey].name
  vm_size                     = var.inputs.vm.win_vm.vm_size
  vm_admin_username           = var.inputs.vm.win_vm.admin_username
  vm_admin_password           = var.inputs.vm.win_vm.admin_password
  vm_network_interface_ids    = [ module.vm_nic.nic_id ]
  vm_license_type             = var.inputs.vm.win_vm.vm_license_type
  vm_enable_aad_login = var.inputs.vm.win_vm.vm_enable_aad_login #true
  vm_encryption_at_host_enabled = var.inputs.vm.win_vm.vm_encryption_at_host_enabled #true
}

module "vm_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "diag-${var.inputs.domain}-${var.inputs.environment}-vm"
  resource_id                = module.vm.vm_id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  metric_categories_override = var.inputs.vm.win_vm.metric_categories
  log_categories_override    = var.inputs.vm.win_vm.log_categories
  depends_on = [module.vm]
}
