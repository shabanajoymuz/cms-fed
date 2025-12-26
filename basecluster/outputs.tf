output "aks_id" {
  description = "Resource ID of the AKS cluster."
  value       = module.aks.aks_id
}

output "aks_cluster_name" {
  description = "Name of the AKS cluster."
  value       = module.aks.aks_name
}
output "aks_fqdn" {
  description = "Fully qualified domain name of the AKS API server."
  value       = module.aks.aks_fqdn
}

output "aks_node_resource_group_id" {
  value       = module.aks.aks_node_resource_group_id
}

output "aks_kube_config" {
  description = "Safe structured kubeconfig block for use by Kubernetes provider."
  value = module.aks.kube_config
  sensitive = true
}

output "oidc_issuer_url" {
  value = module.aks.oidc_issuer_url
}