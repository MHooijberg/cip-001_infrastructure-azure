# Find the hosted zone in Route53 (assumes the zone exists in your account)
data "aws_route53_zone" "primary" {
  provider     = aws.route53
  name         = var.root_domain_name
  private_zone = false
}

# Front Door DNS validation record for the custom domain
resource "aws_route53_record" "frontdoor_validation" {
  provider = aws.route53
  zone_id  = data.aws_route53_zone.primary.zone_id
  name     = "_dnsauth.${local.computed_domain}"
  type     = "TXT"
  ttl      = 300
  records  = [azurerm_cdn_frontdoor_custom_domain.custom.validation_token]
}

# CNAME record pointing your subdomain to Front Door
resource "aws_route53_record" "frontdoor_cname" {
  provider = aws.route53
  zone_id  = data.aws_route53_zone.primary.zone_id
  name     = local.computed_domain
  type     = "CNAME"
  ttl      = 300
  records  = [azurerm_cdn_frontdoor_endpoint.fd_endpoint.host_name]

  # Ensure the route exists before validation so Front Door can complete domain onboarding
  depends_on = [azurerm_cdn_frontdoor_route.site]
}
