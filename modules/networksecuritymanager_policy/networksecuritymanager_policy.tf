resource "aws_networksecuritymanager_policy" "networksecuritymanager_policy" {
  description   = var.networksecuritymanager_policy_description
  firewall_type = var.networksecuritymanager_policy_firewall_type
  is_published  = var.networksecuritymanager_policy_is_published
  name          = var.networksecuritymanager_policy_name
  priority      = var.networksecuritymanager_policy_priority
  tags          = var.networksecuritymanager_policy_tags


  dynamic "configuration" {
    for_each = var.networksecuritymanager_policy_configuration
      content {
        remediation_enabled = configuration.value["remediation_enabled"]
        resources_clean_up  = configuration.value["resources_clean_up"]
        dynamic "igw_firewall_config" {
          for_each = configuration.value.igw_firewall_config
            content {
              default_subnet_connectivity = igw_firewall_config.value["default_subnet_connectivity"]
              dynamic "subnet_connectivity_override" {
                for_each = igw_firewall_config.value.subnet_connectivity_override
                  content {
                    connectivity_type = subnet_connectivity_override.value["connectivity_type"]
                    scope_arn         = subnet_connectivity_override.value["scope_arn"]
                  }
              }
            }
        }
        dynamic "waf_config" {
          for_each = configuration.value.waf_config
            content {
              conflict_resolution                  = waf_config.value["conflict_resolution"]
              existing_customer_web_acl_resolution = waf_config.value["existing_customer_web_acl_resolution"]
            }
        }
      }
  }
  dynamic "template_or_rule" {
    for_each = var.networksecuritymanager_policy_template_or_rule
      content {
        rule_identifier     = template_or_rule.value["rule_identifier"]
        template_identifier = template_or_rule.value["template_identifier"]
      }
  }
}
