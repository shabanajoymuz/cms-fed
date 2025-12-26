terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
   backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

provider "azurerm" {
  alias           = "mgmt"
    features {}
  subscription_id = var.inputs.mgmt_subscription_id
  resource_provider_registrations = "none"
}

provider "azurerm" {
  alias           = "conn"
    features {}
  subscription_id = var.inputs.conn_hub_subscription_id
  resource_provider_registrations = "none"
}