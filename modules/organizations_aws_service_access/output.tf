output "organizations_aws_service_access_date_enabled" {
  description = "Date and time that the service was enabled, in RFC 3339 format"
  value       = element(concat(aws_organizations_aws_service_access.organizations_aws_service_access.*.date_enabled, [""]), 0)
}
