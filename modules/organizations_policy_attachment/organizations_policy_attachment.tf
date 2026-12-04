resource "aws_organizations_policy_attachment" "organizations_policy_attachment" {
  policy_id    = var.organizations_policy_attachment_policy_id
  skip_destroy = var.organizations_policy_attachment_skip_destroy
  target_id    = var.organizations_policy_attachment_target_id
}
