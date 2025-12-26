terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.74.0"
    }
    azapi = {
      source  = "azure/azapi"
      version = ">=1.13.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">=2.25"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">=2.12"
    }
  }
   backend "azurerm" {}
}

provider "azapi" {}
provider "azurerm" {
  alias           = "mgmt"
    features {}
  subscription_id = var.inputs.mgmt_subscription_id
  resource_provider_registrations = "none"
}

provider "azurerm" {
  alias           = "dns_zone_sub"
    features {}
  subscription_id = var.inputs.conn_hub_subscription_id
  resource_provider_registrations = "none"
}

provider "azurerm" {
  features {}
}



provider "kubernetes" {
  host                   = module.aks.kube_config.host
  client_certificate     = base64decode(module.aks.kube_config.client_certificate)
  client_key             = base64decode(module.aks.kube_config.client_key)
  cluster_ca_certificate = base64decode(module.aks.kube_config.cluster_ca_certificate)
}

provider "helm" {
  kubernetes = {
    host                   = module.aks.kube_config.host
    client_certificate     = base64decode(module.aks.kube_config.client_certificate)
    client_key             = base64decode(module.aks.kube_config.client_key)
    cluster_ca_certificate = base64decode(module.aks.kube_config.cluster_ca_certificate)
  }
}



