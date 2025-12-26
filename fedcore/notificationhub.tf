module "notification_hub" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/services?ref=main"
  notification_hub_namespace_name      = "notification-namespace-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}"
  notification_hub_resource_group_name = data.azurerm_resource_group.fed_core_rg.name
  notification_hub_location           = var.inputs.default_location
  notification_hub_namespace_type = var.inputs.notification_hub.namespace_type
  notification_hub_namespace_sku = var.inputs.notification_hub.sku_name
  notification_hub_namespace_tags = var.inputs.notification_hub.tags
  notification_hub_name = "notification-hub-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}"
  notification_hub_authorization_rules =var.inputs.notification_hub.notification_hub_authorization_rules
  notification_hub_tags = var.inputs.notification_hub.tags      
  notification_hub_log_analytics_workspace_id = data.azurerm_log_analytics_workspace.mgmt.id
  notification_hub_log_categories = var.inputs.notification_hub.log_categories
  notification_hub_metric_categories =var.inputs.notification_hub.metric_categories
}

