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

variable "to_address" {
  description = "Email address for receiving notifications."
  type        = string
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

variable "communication_data_location" {
  description = "Azure Communication Services data location (e.g., Europe, UnitedStates)."
  type        = string
  default     = "Europe"
}

variable "function_node_version" {
  description = "Node.js version for the Function App runtime."
  type        = string
  default     = "20"
}

variable "functions_extension_version" {
  description = "Functions runtime version."
  type        = string
  default     = "~4"
}

variable "function_sku_name" {
  description = "Service plan SKU for the Function App."
  type        = string
  default     = "Y1"
}

variable "function_zip_path" {
  description = "Optional path to a zip package for deployment via Terraform."
  type        = string
  default     = ""
}

variable "cors_allowed_origins" {
  description = "Optional list of allowed CORS origins for the Function App. If empty, defaults to the project domain only."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to Azure resources."
  type        = map(string)
  default     = {}
}
