output "osis_pipeline_ingest_endpoint_urls" {
  description = "The list of ingestion endpoints for the pipeline, which you can send data to"
  value       = element(concat(aws_osis_pipeline.osis_pipeline.*.ingest_endpoint_urls, [""]), 0)
}
output "osis_pipeline_pipeline_arn" {
  description = "ARN of the pipeline"
  value       = element(concat(aws_osis_pipeline.osis_pipeline.*.pipeline_arn, [""]), 0)
}
