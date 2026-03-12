# Find the hosted zone in Route53 (assumes the zone exists in your account)
data "aws_route53_zone" "primary" {
  provider     = aws.route53
  name         = var.root_domain_name
  private_zone = false
}

locals {
  email_verification_records = try(azurerm_email_communication_service_domain.custom.verification_records[0], null)
  email_dns_records = local.email_verification_records == null ? {} : {
    domain = local.email_verification_records.domain
    dkim   = local.email_verification_records.dkim
    dkim2  = local.email_verification_records.dkim2
    dmarc  = local.email_verification_records.dmarc
    spf    = local.email_verification_records.spf
  }
}

resource "aws_route53_record" "email_dns" {
  provider = aws.route53
  for_each = { for key, record in local.email_dns_records : key => record if record != null }

  zone_id = data.aws_route53_zone.primary.zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = try(each.value.ttl, 3600)
  records = [each.value.value]
}
