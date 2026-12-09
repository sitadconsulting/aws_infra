resource "aws_media_store_container" "media_store_container" {
  name = var.media_store_container_name
  tags = var.media_store_container_tags
}
