resource "aws_networkfirewall_resource_policy" "networkfirewall_resource_policy" {
  policy        = var.networkfirewall_resource_policy_policy
  resource_arn  = var.networkfirewall_resource_policy_resource_arn
}
