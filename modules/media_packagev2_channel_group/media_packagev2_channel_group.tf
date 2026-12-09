resource "aws_media_packagev2_channel_group" "media_packagev2_channel_group" {
  description = var.media_packagev2_channel_group_description
  name        = var.media_packagev2_channel_group_name
  tags        = var.media_packagev2_channel_group_tags
}
