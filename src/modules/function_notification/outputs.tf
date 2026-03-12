output "function_app_default_hostname" {
  description = "Default hostname for the Function App."
  value       = azurerm_linux_function_app.contact_api.default_hostname
}

output "from_address" {
  description = "From address configured for email sending."
  value       = local.from_address
}

output "email_domain" {
  description = "Email domain configured for Azure Communication Services."
  value       = local.computed_domain
}
