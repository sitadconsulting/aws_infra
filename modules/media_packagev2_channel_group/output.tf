output "media_packagev2_channel_group_arn" {
  description = "ARN of the channel group"
  value       = element(concat(aws_media_packagev2_channel_group.media_packagev2_channel_group.*.arn, [""]), 0)
}
output "media_packagev2_channel_group_egress_domain" {
  description = "Egress domain of the channel group"
  value       = element(concat(aws_media_packagev2_channel_group.media_packagev2_channel_group.*.egress_domain, [""]), 0)
}
