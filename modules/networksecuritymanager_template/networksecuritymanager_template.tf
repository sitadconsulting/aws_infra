resource "aws_networksecuritymanager_template" "networksecuritymanager_template" {
  description   = var.networksecuritymanager_template_description
  firewall_type = var.networksecuritymanager_template_firewall_type
  is_published  = var.networksecuritymanager_template_is_published
  name          = var.networksecuritymanager_template_name
  rule_arns     = var.networksecuritymanager_template_rule_arns
  tags          = var.networksecuritymanager_template_tags
}
