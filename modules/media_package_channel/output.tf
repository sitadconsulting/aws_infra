output "media_package_channel_arn" {
  description = "ARN of the channel"
  value       = element(concat(aws_media_package_channel.media_package_channel.*.arn, [""]), 0)
}
output "media_package_channel_hls_ingest" {
  description = "Single item list of HLS ingest information"
  value       = element(concat(aws_media_package_channel.media_package_channel.*.hls_ingest, [""]), 0)
}
output "media_package_channel_id" {
  description = "Same as channel_id"
  value       = element(concat(aws_media_package_channel.media_package_channel.*.id, [""]), 0)
}
