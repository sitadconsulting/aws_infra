resource "aws_costoptimizationhub_preferences" "costoptimizationhub_preferences" {
  member_account_discount_visibility = var.costoptimizationhub_preferences_member_account_discount_visibility
  savings_estimation_mode            = var.costoptimizationhub_preferences_savings_estimation_mode
}
