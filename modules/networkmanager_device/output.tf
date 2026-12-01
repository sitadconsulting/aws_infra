output "networkmanager_device_arn" {
  description = "ARN of the device"
  value       = element(concat(aws_networkmanager_device.networkmanager_device.*.arn, [""]), 0)
}
