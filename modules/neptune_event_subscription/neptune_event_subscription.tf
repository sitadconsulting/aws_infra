resource "aws_neptune_event_subscription" "neptune_event_subscription" {
  enabled          = var.neptune_event_subscription_enabled
  event_categories = var.neptune_event_subscription_event_categories
  name             = var.neptune_event_subscription_name
  name_prefix      = var.neptune_event_subscription_name_prefix
  sns_topic_arn    = var.neptune_event_subscription_sns_topic_arn
  source_ids       = var.neptune_event_subscription_source_ids
  source_type      = var.neptune_event_subscription_source_type
  tags             = var.neptune_event_subscription_tags
}
