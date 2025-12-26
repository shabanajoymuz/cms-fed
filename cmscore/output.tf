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
output "secret_name" {
  description = "The name of the Key Vault secret"
  value       = module.kv_secret_postgres_password.secret_name
}

output "secret_value" {
  description = "The value of the Key Vault secret"
  value       = module.kv_secret_postgres_password.secret_value
  sensitive   = true
}
output "storage_account_id" {
  description = "ID of the storage account"
  value       = module.storage_account.storage_account_id
}

output "storage_account_name" {
  description = "ID of the storage account"
  value       = module.storage_account.storage_account_name
}

output "postgresql_server_id" {
  description = "The ID of the PostgreSQL Flexible Server"
  value       = module.postgresql_vnet_integrated.postgresql_server_id
}

output "postgresql_server_name" {
  description = "The name of the PostgreSQL Flexible Server"
  value       = module.postgresql_vnet_integrated.postgresql_server_name
}

