resource "aws_organizations_resource_policy" "organizations_resource_policy" {
  content = var.organizations_resource_policy_content
  tags    = var.organizations_resource_policy_tags
}
