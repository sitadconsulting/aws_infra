resource "aws_networkmanager_customer_gateway_association" "networkmanager_customer_gateway_association" {
  customer_gateway_arn = var.networkmanager_customer_gateway_association_customer_gateway_arn
  device_id            = var.networkmanager_customer_gateway_association_device_id
  global_network_id    = var.networkmanager_customer_gateway_association_global_network_id 
  link_id              = var.networkmanager_customer_gateway_association_link_id
}
