resource "aws_organizations_tag" "organizations_tag" {
  key          = var.organizations_tag_key
  resource_id  = var.organizations_tag_resource_id
  value        = var.organizations_tag_value
}
