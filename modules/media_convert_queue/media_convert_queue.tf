resource "aws_media_convert_queue" "media_convert_queue" {
  concurrent_jobs = var.media_convert_queue_concurrent_jobs
  description     = var.media_convert_queue_description
  name            = var.media_convert_queue_name
  pricing_plan    = var.media_convert_queue_pricing_plan
  status          = var.media_convert_queue_status
  tags            = var.media_convert_queue_tags

  dynamic "reservation_plan_settings" {
    for_each = var.media_convert_queue_reservation_plan_settings
      content {
        commitment     = reservation_plan_settings.value["commitment"]
        renewal_type   = reservation_plan_settings.value["renewal_type"]
        reserved_slots = reservation_plan_settings.value["reserved_slots"]
      }
  }
}
