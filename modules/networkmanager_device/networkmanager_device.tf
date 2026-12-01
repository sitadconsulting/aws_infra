resource "aws_networkmanager_device" "networkmanager_device" {
  description       = var.networkmanager_device_description
  global_network_id = var.networkmanager_device_global_network_id
  model             = var.networkmanager_device_model
  serial_number     = var.networkmanager_device_serial_number
  site_id           = var.networkmanager_device_site_id
  tags              = var.networkmanager_device_tags
  type              = var.networkmanager_device_type
  vendor            = var.networkmanager_device_vendor

  dynamic "aws_location" {
    for_each = var.networkmanager_device_aws_location
      content {
        subnet_arn = aws_location.value["subnet_arn"]
        zone       = aws_location.value["zone"]
      }
  }
  dynamic "location" {
    for_each = var.networkmanager_device_location
      content {
        address   = location.value["address"]
        latitude  = location.value["latitude"]
        longitude = location.value["longitude"]
      }
  }
}
