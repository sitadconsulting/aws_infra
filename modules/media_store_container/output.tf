output "media_store_container_arn" {
  description = "ARN of the container"
  value       = element(concat(aws_media_store_container.media_store_container.*.arn, [""]), 0)
}
output "media_store_container_endpoint" {
  description = "DNS endpoint of the container"
  value       = element(concat(aws_media_store_container.media_store_container.*.endpoint, [""]), 0)
}
