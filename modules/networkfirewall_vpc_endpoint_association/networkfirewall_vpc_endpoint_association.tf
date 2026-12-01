resource "aws_networkfirewall_vpc_endpoint_association" "networkfirewall_vpc_endpoint_association" {
  description  = var.networkfirewall_vpc_endpoint_association_description
  firewall_arn = var.networkfirewall_vpc_endpoint_association_firewall_arn
  tags         = var.networkfirewall_vpc_endpoint_association_tags
  vpc_id       = var.networkfirewall_vpc_endpoint_association_vpc_id

  dynamic "subnet_mapping" {
    for_each = var.networkfirewall_vpc_endpoint_association_subnet_mapping
      content {
        ip_address_type = subnet_mapping.value["ip_address_type"]
        subnet_id       = subnet_mapping.value["subnet_id"]
      }
  }
}
