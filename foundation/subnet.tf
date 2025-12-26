module "subnets" {
  source               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-subnet?ref=main"
  for_each             = var.inputs.subnets
  name                 = each.value.name
  virtual_network_name = module.vnet.name
  resource_group_name  = module.resource_groups[each.value.resourcegroupkey].name
  address_prefix       = var.inputs.subnets[each.key].address_prefix
  subnet_delegation    = try(each.value.subnet_delegation, null)
}