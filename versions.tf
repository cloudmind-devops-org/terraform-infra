terraform {
  required_version = ">= 1.6.0"

  backend "azurerm" {
    resource_group_name  = "rg-tfstate-devops-platform"
    storage_account_name = "tfstatedevops88762144"
    container_name       = "tfstate"
    key                  = "platform.terraform.tfstate"
    use_azuread_auth     = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}



provider "azurerm" {
  features {}
}



provider "kubernetes" {
  host                   = azurerm_kubernetes_cluster.platform.kube_config[0].host
  client_certificate     = base64decode(azurerm_kubernetes_cluster.platform.kube_config[0].client_certificate)
  client_key             = base64decode(azurerm_kubernetes_cluster.platform.kube_config[0].client_key)
  cluster_ca_certificate = base64decode(azurerm_kubernetes_cluster.platform.kube_config[0].cluster_ca_certificate)
}