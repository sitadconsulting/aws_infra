resource "aws_osis_resource_policy" "osis_resource_policy" {
  policy       = var.osis_resource_policy_policy
  resource_arn = var.osis_resource_policy_resource_arn
}
