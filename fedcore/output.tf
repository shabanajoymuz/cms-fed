output "acr_id" {
  description = "Azure Container Registry resource ID"
  value       = module.acr.acr_id
}

output "acr_name" {
  description = "Azure Container Registry resource ID"
  value       = module.acr.acr_name
}
output "acr_login_server" {
  description = "Login server for the ACR"
  value       = module.acr.acr_login_server
}


output "key_vault_id" {
  description = "The ID of the Key Vault"
  value       = module.keyvault.key_vault_id
}

output "key_vault_name" {
  description = "The name of the Key Vault"
  value       = module.keyvault.key_vault_name
}

output "storage_account_id" {
  description = "ID of the storage account"
  value       = module.storage_account.storage_account_id
}

output "storage_account_name" {
  description = "ID of the storage account"
  value       = module.storage_account.storage_account_name
}

output "notification_hub_namespace_name" {
  value = module.notification_hub.notification_hub_namespace_name
}

output "notification_hub_name" {
  value = module.notification_hub.notification_hub_name
}

# Notification Hub Outputs
output "notification_hub_id" {
  description = "The ID of the notification hub"
  value       = module.notification_hub.notification_hub_id
}



