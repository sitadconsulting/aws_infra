output "networksecuritymanager_deployment_arn" {
  description = "ARN of the deployment"
  value       = element(concat(aws_networksecuritymanager_deployment.networksecuritymanager_deployment.*.arn, [""]), 0)
}
