output "odb_iam_role_association_status" {
  description = "Current IAM role association status"
  value       = element(concat(aws_odb_iam_role_association.odb_iam_role_association.*.status, [""]), 0)
}
output "odb_iam_role_association_status_reason" {
  description = "Additional details about the current status, when available"
  value       = element(concat(aws_odb_iam_role_association.odb_iam_role_association.*.status_reason, [""]), 0)
}
