resource "azurerm_communication_service" "main" {
  name                = local.communication_service_name
  resource_group_name = var.resource_group_name
  data_location       = var.communication_data_location

  tags = var.tags
}

resource "azurerm_email_communication_service" "email" {
  name                = local.email_service_name
  resource_group_name = var.resource_group_name
  data_location       = var.communication_data_location

  tags = var.tags
}

resource "azurerm_email_communication_service_domain" "custom" {
  name                 = local.computed_domain
  email_service_id     = azurerm_email_communication_service.email.id
  domain_management    = "CustomerManaged"
  user_engagement_tracking_enabled = false
}

resource "azurerm_communication_service_email_domain_association" "email" {
  communication_service_id = azurerm_communication_service.main.id
  email_service_domain_id  = azurerm_email_communication_service_domain.custom.id
}
