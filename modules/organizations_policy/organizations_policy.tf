resource "aws_organizations_policy" "organizations_policy" {
  content      = var.organizations_policy_content
  description  = var.organizations_policy_description
  name         = var.organizations_policy_name
  skip_destroy = var.organizations_policy_skip_destroy
  tags         = var.organizations_policy_tags
  type         = var.organizations_policy_type
}
