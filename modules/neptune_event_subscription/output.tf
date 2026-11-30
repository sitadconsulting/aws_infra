output "neptune_event_subscription_arn" {
  description = "ARN of the Neptune event notification subscription"
  value       = element(concat(aws_neptune_event_subscription.neptune_event_subscription.*.arn, [""]), 0)
}
output "neptune_event_subscription_customer_aws_id" {
  description = "The AWS customer account associated with the Neptune event notification subscription"
  value       = element(concat(aws_neptune_event_subscription.neptune_event_subscription.*.customer_aws_id, [""]), 0)
}
output "neptune_event_subscription_id" {
  description = "The name of the Neptune event notification subscription"
  value       = element(concat(aws_neptune_event_subscription.neptune_event_subscription.*.id, [""]), 0)
}
