variable "project_name" {
  description = "Project name used for naming resources."
  type        = string
}

variable "root_domain_name" {
  description = "Root domain name (e.g., mhooijberg.com). Used for Route53 zone lookup."
  type        = string
}

variable "project_domain" {
  description = "Full domain name for this project (e.g., cip-001.mhooijberg.com or dev.cip-001.mhooijberg.com)."
  type        = string
}

variable "enable_index_fallback" {
  description = "Enable index.html fallback for SPA routing."
  type        = bool
}

variable "environment" {
  description = "The name of the environment (e.g., dev, prod)."
  type        = string
}

variable "resource_group_name" {
  description = "Azure resource group name."
  type        = string
}

variable "location" {
  description = "Azure region for resources."
  type        = string
}

variable "front_door_sku" {
  description = "Azure Front Door SKU."
  type        = string
  default     = "Standard_AzureFrontDoor"
}

variable "storage_replication_type" {
  description = "Storage account replication type."
  type        = string
  default     = "LRS"
}

variable "link_to_default_frontdoor_domain" {
  description = "Expose the default Front Door endpoint in addition to the custom domain."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to Azure resources."
  type        = map(string)
  default     = {}
}
