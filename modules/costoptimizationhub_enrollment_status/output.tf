output "costoptimizationhub_enrollment_status_status" {
  description = "Status of enrollment. When the resource is present in Terraform, its status will always be Active"
  value       = element(concat(aws_costoptimizationhub_enrollment_status.costoptimizationhub_enrollment_status.*.status, [""]), 0)
}
