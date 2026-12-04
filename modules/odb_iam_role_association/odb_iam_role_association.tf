resource "aws_odb_iam_role_association" "odb_iam_role_association" {
  aws_integration = var.odb_iam_role_association_aws_integration
  iam_role_arn    = var.odb_iam_role_association_iam_role_arn
  resource_arn    = var.odb_iam_role_association_resource_arn
}
