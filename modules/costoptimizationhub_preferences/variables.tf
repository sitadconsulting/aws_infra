variable "costoptimizationhub_preferences_member_account_discount_visibility" {
  description = "(Optional) Customize whether the member accounts can see the "After Discounts" savings estimates. Valid values are All and None. Default value is All"
  type        = string
  default     = null
}
variable "costoptimizationhub_preferences_savings_estimation_mode" {
  description = "(Optional) Customize how estimated monthly savings are calculated. Valid values are BeforeDiscounts and AfterDiscounts. Default value is BeforeDiscounts"
  type        = string
  default     = null
}
