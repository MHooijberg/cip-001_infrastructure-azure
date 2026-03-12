variable "project_name" {
  description = "Project name used for naming resources"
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
  description = "Email address for receiving notifications"
  type        = string
}

variable "enable_index_fallback" {
  description = "Enable index.html fallback for SPA routing"
  type        = bool
}

variable "azure_location" {
  description = "Azure region for resources."
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Azure resource group name."
  type        = string
}

variable "communication_data_location" {
  description = "Azure Communication Services data location."
  type        = string
  default     = "Europe"
}

variable "aws_region_route53" {
  description = "AWS region used for Route53 (global service)."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "Optional AWS CLI profile name for Route53 access."
  type        = string
  default     = ""
}

variable "function_zip_path" {
  description = "Optional path to a zip package for deployment via Terraform."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags applied to Azure resources."
  type        = map(string)
  default     = {}
}

variable "environment" {
  description = "The name of the environment (e.g., dev, prod)."
  type        = string

  validation {
    condition     = var.environment == "prod"
    error_message = "This value cannot be changed."
  }
}
