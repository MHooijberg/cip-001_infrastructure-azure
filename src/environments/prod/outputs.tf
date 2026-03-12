output "static_site_custom_domain" {
  description = "Custom domain for the static website."
  value       = module.static_website.custom_domain
}

output "front_door_endpoint" {
  description = "Front Door default endpoint hostname."
  value       = module.static_website.front_door_endpoint_host
}

output "storage_account_name" {
  description = "Storage account hosting the static site."
  value       = module.static_website.storage_account_name
}

output "function_app_hostname" {
  description = "Default Function App hostname."
  value       = module.function_notification.function_app_default_hostname
}
