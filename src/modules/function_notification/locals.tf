locals {
  is_prod         = var.environment == "prod"
  computed_domain = local.is_prod ? var.project_domain : "${var.environment}.${var.project_domain}"
  from_address    = "noreply@${local.computed_domain}"

  name_prefix = lower(regexreplace("${var.project_name}-${var.environment}", "[^0-9a-z-]", ""))
  storage_seed = lower(regexreplace("${var.project_name}${var.environment}", "[^0-9a-z]", ""))

  function_storage_account_name = substr("${local.storage_seed}func${random_string.storage_suffix.result}", 0, 24)
  service_plan_name             = substr("${local.name_prefix}-func-plan", 0, 63)
  function_app_name             = substr("${local.name_prefix}-contact-api", 0, 60)
  communication_service_name    = substr("${local.name_prefix}-acs", 0, 63)
  email_service_name            = substr("${local.name_prefix}-email", 0, 63)

  effective_cors_allowed_origins = length(var.cors_allowed_origins) > 0 ? var.cors_allowed_origins : [
    "https://${local.computed_domain}",
  ]
}
