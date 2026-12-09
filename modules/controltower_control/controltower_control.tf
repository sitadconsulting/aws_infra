resource "aws_controltower_control" "controltower_control" {
  control_identifier = var.controltower_control_control_identifier
  target_identifier  = var.controltower_control_target_identifier

  dynamic "parameters" {
    for_each = var.controltower_control_parameters
      content {
        key   = parameters.value["key"]
        value = parameters.value["value"]
      }
  }
}
