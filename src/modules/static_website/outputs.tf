output "static_website_endpoint" {
  description = "The Azure Storage static website endpoint."
  value       = azurerm_storage_account.static.primary_web_endpoint
}

output "storage_account_name" {
  description = "Storage account name hosting the static website."
  value       = azurerm_storage_account.static.name
}

output "front_door_endpoint_host" {
  description = "Front Door default endpoint host name."
  value       = azurerm_cdn_frontdoor_endpoint.fd_endpoint.host_name
}

output "custom_domain" {
  description = "Custom domain for the static website."
  value       = local.computed_domain
}
