terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.6.0"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "aws" {
  alias  = "route53"
  region = var.aws_region_route53
  profile = var.aws_profile != "" ? var.aws_profile : null
}

resource "azurerm_resource_group" "core" {
  name     = var.resource_group_name
  location = var.azure_location
  tags     = var.tags
}

module "static_website" {
  source = "../../modules/static_website"

  providers = {
    azurerm    = azurerm
    aws.route53 = aws.route53
  }

  project_name          = var.project_name
  root_domain_name      = var.root_domain_name
  project_domain        = var.project_domain
  enable_index_fallback = var.enable_index_fallback
  environment           = var.environment
  resource_group_name   = azurerm_resource_group.core.name
  location              = azurerm_resource_group.core.location
  tags                  = var.tags
}

module "function_notification" {
  source = "../../modules/function_notification"

  providers = {
    azurerm    = azurerm
    aws.route53 = aws.route53
  }

  project_name                = var.project_name
  root_domain_name            = var.root_domain_name
  project_domain              = var.project_domain
  to_address                  = var.to_address
  environment                 = var.environment
  resource_group_name         = azurerm_resource_group.core.name
  location                    = azurerm_resource_group.core.location
  communication_data_location = var.communication_data_location
  function_zip_path           = var.function_zip_path
  tags                        = var.tags
}
