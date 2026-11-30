resource "aws_networkfirewall_firewall" "networkfirewall_firewall" {
  availability_zone_change_protection = var.networkfirewall_firewall_availability_zone_change_protection
  delete_protection                   = var.networkfirewall_firewall_delete_protection
  description                         = var.networkfirewall_firewall_description
  enabled_analysis_types              = var.networkfirewall_firewall_enabled_analysis_types
  firewall_policy_arn                 = var.networkfirewall_firewall_firewall_policy_arn
  firewall_policy_change_protection   = var.networkfirewall_firewall_firewall_policy_change_protection
  name                                = var.networkfirewall_firewall_name
  subnet_change_protection            = var.networkfirewall_firewall_subnet_change_protection
  tags                                = var.networkfirewall_firewall_tags
  transit_gateway_id                  = var.networkfirewall_firewall_transit_gateway_id
  vpc_id                              = var.networkfirewall_firewall_vpc_id


  dynamic "availability_zone_mapping" {
    for_each = var.networkfirewall_firewall_availability_zone_mapping
      content {
        availability_zone_id = availability_zone_mapping.value["availability_zone_id"]
      }
  }
  dynamic "encryption_configuration" {
    for_each = var.networkfirewall_firewall_encryption_configuration
      content {
        key_id = encryption_configuration.value["key_id"]
        type   = encryption_configuration.value["type"]      
      }
  }
  dynamic "subnet_mapping" {
    for_each = var.networkfirewall_firewall_subnet_mapping
      content {
        ip_address_type = subnet_mapping.value["ip_address_type"]
        subnet_id       = subnet_mapping.value["subnet_id"] 
      }
  }
}
