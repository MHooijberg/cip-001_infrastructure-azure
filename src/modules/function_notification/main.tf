terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
    aws = {
      source                = "hashicorp/aws"
      configuration_aliases = [aws.route53]
    }
    random = {
      source = "hashicorp/random"
    }
  }
}
