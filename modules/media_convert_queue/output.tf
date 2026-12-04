output "media_convert_queue_arn" {
  description = "ARN of the queue"
  value       = element(concat(aws_media_convert_queue.media_convert_queue.*.arn, [""]), 0)
}
output "media_convert_queue_id" {
  description = "Same as name"
  value       = element(concat(aws_media_convert_queue.media_convert_queue.*.id, [""]), 0)
}
