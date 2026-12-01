resource "aws_networkmanager_attachment_accepter" "networkmanager_attachment_accepter" {
  attachment_id   = var.networkmanager_attachment_accepter_attachment_id
  attachment_type = var.networkmanager_attachment_accepter_attachment_type
}
