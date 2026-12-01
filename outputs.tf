output "route53_zone_id" {
  description = "Route 53 hosted zone ID for tommykeyapp.com"
  value       = aws_route53_zone.main.zone_id
}

output "acm_certificate_arn" {
  description = "ACM wildcard certificate ARN for *.tommykeyapp.com"
  value       = aws_acm_certificate.wildcard.arn
}

output "github_oidc_provider_arn" {
  description = "GitHub Actions の OIDC ID プロバイダーの ARN (各アプリのロールの信頼ポリシーで使う)"
  value       = aws_iam_openid_connect_provider.github.arn
}
