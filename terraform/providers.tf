terraform {
  required_version = ">= 1.4.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.30.0"
    }
  }
}

provider "azurerm" {
  features {}

  resource_provider_registrations = "none"
  subscription_id                 = "e85a9b8e-645d-44e7-940e-8c3e41b38f5e"
}

