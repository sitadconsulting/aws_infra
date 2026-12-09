output "medialive_channel_arn" {
  description = "ARN of the Channel"
  value       = element(concat(aws_medialive_channel.medialive_channel.*.arn, [""]), 0)
}
output "medialive_channel_channel_id" {
  description = "ID of the Channel"
  value       = element(concat(aws_medialive_channel.medialive_channel.*.channel_id, [""]), 0)
}
output "medialive_channel_channel_vpc_availability_zones" {
  description = "Availability zones where the network interfaces are created"
  value       = element(concat(aws_medialive_channel.medialive_channel.vpc.*.availability_zones, [""]), 0)
}
output "medialive_channel_channel_vpc_network_interface_ids" {
  description = "Network interface IDs created in the output VPC"
  value       = element(concat(aws_medialive_channel.medialive_channel.vpc.*.network_interface_ids, [""]), 0)
}
