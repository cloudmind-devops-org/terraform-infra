variable "resource_group_name" {
  description = "Name of the Azure resource group for the DevOps platform."
  type        = string
}

variable "location" {
  description = "Azure region in which to create the resource group."
  type        = string
}

variable "aks_location" {
  description = "Azure region in which to create the AKS cluster."
  type        = string
  default     = "swedencentral"
}

variable "acr_name" {
  description = "Globally unique Azure Container Registry name (lowercase letters and numbers only)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{5,50}$", var.acr_name))
    error_message = "The ACR name must be 5 to 50 lowercase letters or numbers."
  }
}
