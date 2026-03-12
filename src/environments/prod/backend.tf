terraform {
  backend "azurerm" {
    resource_group_name  = "rg-cip-001-tfstate"
    storage_account_name = "cip001tfstate"
    container_name       = "tfstate"
    key                  = "prod/terraform.tfstate"
  }
}
