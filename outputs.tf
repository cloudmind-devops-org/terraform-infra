output "resource_group_name" {
  description = "Name of the platform resource group."
  value       = azurerm_resource_group.platform.name
}

output "resource_group_location" {
  description = "Azure region of the platform resource group."
  value       = azurerm_resource_group.platform.location
}

output "acr_login_server" {
  description = "Login server hostname for the Azure Container Registry."
  value       = azurerm_container_registry.platform.login_server
}

output "aks_cluster_name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.platform.name
}
