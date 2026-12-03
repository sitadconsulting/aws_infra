output "osis_pipeline_endpoint_id" {
  description = "Unique identifier for the endpoint"
  value       = element(concat(aws_osis_pipeline_endpoint.osis_pipeline_endpoint.*.id, [""]), 0)
}
output "osis_pipeline_endpoint_status" {
  description = "Status of the endpoint"
  value       = element(concat(aws_osis_pipeline_endpoint.osis_pipeline_endpoint.*.status, [""]), 0)
}
output "osis_pipeline_endpoint_vpc_id" {
  description = "ID of the VPC. Derived from subnet_ids"
  value       = element(concat(aws_osis_pipeline_endpoint.osis_pipeline_endpoint.*.vpc_id, [""]), 0)
}
