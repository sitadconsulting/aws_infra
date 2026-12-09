resource "aws_media_package_channel" "media_package_channel" {
  channel_id  = var.media_package_channel_channel_id
  description = var.media_package_channel_description
  tags        = var.media_package_channel_tags
}
