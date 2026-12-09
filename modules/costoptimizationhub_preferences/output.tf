output "costoptimizationhub_preferences_id" {
  description = "Unique identifier for the preferences resource. Since preferences are for the entire account, this will be the 12-digit account ID"
  value       = element(concat(aws_costoptimizationhub_preferences.costoptimizationhub_preferences.*.id, [""]), 0)
}
