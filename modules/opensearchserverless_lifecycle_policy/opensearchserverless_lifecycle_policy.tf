resource "aws_opensearchserverless_lifecycle_policy" "opensearchserverless_lifecycle_policy" {
  description = var.opensearchserverless_lifecycle_policy_description
  name        = var.opensearchserverless_lifecycle_policy_name
  policy      = var.opensearchserverless_lifecycle_policy_policy
  type        = var.opensearchserverless_lifecycle_policy_type
}
