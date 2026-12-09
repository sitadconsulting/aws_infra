resource "aws_medialive_input_security_group" "medialive_input_security_group" {
  tags = var.medialive_input_security_group_tags

  dynamic "whitelist_rules" {
    for_each = var.medialive_input_security_group_whitelist_rules
      content {
        cidr = whitelist_rules.value["cidr"]
      }
  }
}
