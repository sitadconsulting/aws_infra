resource "aws_networkmanager_vpc_attachment" "networkmanager_vpc_attachment" {
  core_network_id      = var.networkmanager_vpc_attachment_core_network_id
  routing_policy_label = var.networkmanager_vpc_attachment_routing_policy_label
  subnet_arns          = var.networkmanager_vpc_attachment_subnet_arns
  tags                 = var.networkmanager_vpc_attachment_tags
  vpc_arn              = var.networkmanager_vpc_attachment_vpc_arn 

  dynamic "options" {
    for_each = var.networkmanager_vpc_attachment_options
      content {
        appliance_mode_support             = options.value["appliance_mode_support"]
        dns_support                        = options.value["dns_support"]
        ipv6_support                       = options.value["ipv6_support"]
        security_group_referencing_support = options.value["security_group_referencing_support"]
      }
  }
}
