terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.1"
    }
  }

}
provider "azurerm" {
  features {
  }
  subscription_id = "702adced-bab8-409c-988f-2a778f739006"
}
