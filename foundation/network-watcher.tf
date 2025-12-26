module "network_watcher" {
  source                              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-networkwatcher?ref=main"
  network_watcher_name                = var.inputs.network_watcher.name
  network_watcher_location            = var.inputs.default_location
  network_watcher_resource_group_name = module.resource_groups[var.inputs.network_watcher.resourcegroupkey].name
  network_watcher_tags                = var.inputs.network_watcher.tags
}
