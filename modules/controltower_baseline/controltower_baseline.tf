resource "aws_controltower_baseline" "controltower_baseline" {
  baseline_identifier = var.controltower_baseline_baseline_identifier
  baseline_version    = var.controltower_baseline_baseline_version
  tags                = var.controltower_baseline_tags
  target_identifier   = var.controltower_baseline_target_identifier

  dynamic "parameters" {
    for_each = var.controltower_baseline_parameters
      content {
        key   = parameters.value["key"]
        value = parameters.value["value"]
      }
  }
}
