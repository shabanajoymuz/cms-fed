terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
   backend "azurerm" {}
}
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

// provider "kubernetes" {
//   config_raw = base64decode(data.azurerm_key_vault_secret.kubeconfig.value)
// }
