resource "aws_organizations_organizational_unit" "organizations_organizational_unit" {
  name      = var.organizations_organizational_unit_name
  parent_id = var.organizations_organizational_unit_parent_id
  tags      = var.organizations_organizational_unit_tags
}
