module "agfc_alb" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/ingress/terraform-azure-application-gateway-for-containers?ref=main"


  resource_group_name   = data.azurerm_resource_group.core_rg.name
  resource_group_id     = data.azurerm_resource_group.core_rg.id
  location              = var.inputs.default_location
  common_tags           = var.inputs.agfc.tags
  alb_identity_name     = var.inputs.agfc.alb_identity_name
  node_resource_group_id = module.aks.aks_node_resource_group_id 
  reader_role_id         = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/providers/Microsoft.Authorization/roleDefinitions/${var.inputs.agfc.reader_role_id}"
  config_mg_role_id      = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/providers/Microsoft.Authorization/roleDefinitions/${var.inputs.agfc.config_mg_role_id}"
  network_contrib_role_id = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/providers/Microsoft.Authorization/roleDefinitions/${var.inputs.agfc.network_contrib_role_id}"
  
  oidc_issuer_url       = module.aks.oidc_issuer_url
  agfc_name              = var.inputs.agfc.agfc_name
  subnet_id        = data.azurerm_subnet.subnet_appgw.id

  frontends = {
    fe1 = { name = "frontend-cms-${var.inputs.environment}" }
    fe2 = { name = "frontend-fed-${var.inputs.environment}" } # not required for cms uat and prod
  }
  depends_on = [ 
    module.aks
    ]
} 
