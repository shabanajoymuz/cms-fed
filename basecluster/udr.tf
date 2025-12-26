module "aks-udr" {
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-udr?ref=main"
  for_each                = var.inputs.udrs
  udr_name                = "rt-aks-${var.inputs.environment}-frc-01"
  udr_location            = var.inputs.default_location
  udr_resource_group_name = data.azurerm_resource_group.network_rg.name
  udr_tags                = each.value.tags
  udr_routes              = try(each.value.routes, {})
  subnet_associations = {
    "vm-subnet" = {
      subnet_id = data.azurerm_subnet.subnet_aks.id
    }
  }
}