locals {
  is_prod         = var.environment == "prod"
  computed_domain = local.is_prod ? var.project_domain : "${var.environment}.${var.project_domain}"

  name_prefix = lower(regexreplace("${var.project_name}-${var.environment}", "[^0-9a-z-]", ""))
  storage_seed = lower(regexreplace("${var.project_name}${var.environment}", "[^0-9a-z]", ""))

  storage_account_name         = substr("${local.storage_seed}web${random_string.storage_suffix.result}", 0, 24)
  frontdoor_profile_name       = substr("${local.name_prefix}-fdp", 0, 63)
  frontdoor_endpoint_name      = substr("${local.name_prefix}-fde", 0, 63)
  frontdoor_origin_group_name  = substr("${local.name_prefix}-og", 0, 63)
  frontdoor_origin_name        = substr("${local.name_prefix}-origin", 0, 63)
  frontdoor_route_name         = substr("${local.name_prefix}-route", 0, 63)
  frontdoor_custom_domain_name = substr("${local.name_prefix}-cd", 0, 63)
}
