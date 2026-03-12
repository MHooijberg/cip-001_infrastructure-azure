resource "random_string" "storage_suffix" {
  length  = 6
  upper   = false
  lower   = true
  numeric = true
  special = false
}

resource "azurerm_storage_account" "functions" {
  name                     = local.function_storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  min_tls_version          = "TLS1_2"
  https_traffic_only_enabled = true

  tags = var.tags
}

resource "azurerm_service_plan" "functions" {
  name                = local.service_plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.function_sku_name

  tags = var.tags
}

resource "azurerm_linux_function_app" "contact_api" {
  name                = local.function_app_name
  resource_group_name = var.resource_group_name
  location            = var.location

  service_plan_id            = azurerm_service_plan.functions.id
  storage_account_name       = azurerm_storage_account.functions.name
  storage_account_access_key = azurerm_storage_account.functions.primary_access_key

  https_only                 = true
  functions_extension_version = var.functions_extension_version

  site_config {
    application_stack {
      node_version = var.function_node_version
    }

    cors {
      allowed_origins = local.effective_cors_allowed_origins
    }
  }

  app_settings = {
    TO_ADDRESS                               = var.to_address
    FROM_ADDRESS                             = local.from_address
    ENVIRONMENT                              = var.environment
    COMMUNICATION_SERVICES_CONNECTION_STRING = azurerm_communication_service.main.primary_connection_string
  }

  zip_deploy_file = var.function_zip_path != "" ? var.function_zip_path : null

  tags = var.tags
}
