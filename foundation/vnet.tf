module "vnet" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-virtualnetwork?ref=main"
  name                = var.inputs.vnet.name
  address_space       = var.inputs.vnet.address_space
  location            = var.inputs.default_location
  resource_group_name = module.resource_groups[var.inputs.vnet.resourcegroupkey].name
  tags                = var.inputs.vnet.tags
}