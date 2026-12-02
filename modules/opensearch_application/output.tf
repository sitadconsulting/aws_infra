output "opensearch_application_arn" {
  description = "ARN of the OpenSearch application"
  value       = element(concat(aws_opensearch_application.opensearch_application.*.arn, [""]), 0)
}
output "opensearch_application_endpoint" {
  description = "Endpoint URL of the OpenSearch application"
  value       = element(concat(aws_opensearch_application.opensearch_application.*.endpoint, [""]), 0)
}
output "opensearch_application_id" {
  description = "The unique identifier of the OpenSearch application"
  value       = element(concat(aws_opensearch_application.opensearch_application.*.id, [""]), 0)
}
output "opensearch_application_iam_identity_center_options_iam_identity_center_application_arn" {
  description = "If iam_identity_center_options.enabled is true this will hold the ARN of the IAM Identity Center application"
  value       = element(concat(aws_opensearch_application.opensearch_application.iam_identity_center_options.*.iam_identity_center_application_arn, [""]), 0)
}
