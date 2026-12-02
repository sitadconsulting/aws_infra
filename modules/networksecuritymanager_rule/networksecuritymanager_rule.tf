resource "aws_networksecuritymanager_rule" "networksecuritymanager_rule" {
  configuration = var.networksecuritymanager_rule_configuration
  description   = var.networksecuritymanager_rule_description
  firewall_type = var.networksecuritymanager_rule_firewall_type
  is_published  = var.networksecuritymanager_rule_is_published
  name          = var.networksecuritymanager_rule_name
  tags          = var.networksecuritymanager_rule_tags
  type          = var.networksecuritymanager_rule_type
}
