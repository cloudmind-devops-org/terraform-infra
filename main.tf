resource "azurerm_resource_group" "platform" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    managed_by = "terraform"
    project    = "devops-platform"
  }
}

resource "azurerm_container_registry" "platform" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.platform.name
  location            = azurerm_resource_group.platform.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = {
    managed_by = "terraform"
    project    = "devops-platform"
  }
}

resource "azurerm_kubernetes_cluster" "platform" {
  name                = "aks-devops-platform"
  location            = var.aks_location
  resource_group_name = azurerm_resource_group.platform.name
  dns_prefix          = "aks-devops-platform"
  sku_tier            = "Free"

  default_node_pool {
    name            = "system"
    node_count      = 2
    vm_size         = "Standard_D4ads_v6"
    os_disk_size_gb = 64
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    managed_by = "terraform"
    project    = "devops-platform"
  }
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = azurerm_container_registry.platform.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.platform.kubelet_identity[0].object_id
}
