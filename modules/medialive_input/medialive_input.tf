resource "aws_medialive_input" "medialive_input" {
  input_security_groups = var.medialive_input_input_security_groups
  name                  = var.medialive_input_name
  role_arn              = var.medialive_input_role_arn
  tags                  = var.medialive_input_tags
  type                  = var.medialive_input_type
  
  dynamic "destinations" {
    for_each = var.medialive_input_destinations
      content {
        stream_name = destinations.value["stream_name"]
      }
  }
  dynamic "input_devices" {
    for_each = var.medialive_input_input_devices
      content {
        id = input_devices.value["id"]
      }
  }
  dynamic "media_connect_flows" {
    for_each = var.medialive_input_media_connect_flows
      content {
        flow_arn = media_connect_flows.value["flow_arn"]
      }
  }
  dynamic "sources" {
    for_each = var.medialive_input_sources
      content {
        password_param = sources.value["password_param"]
        url            = sources.value["url"]
        username       = sources.value["username"]
      }
  }
  dynamic "vpc" {
    for_each = var.medialive_input_vpc
      content {
        security_group_ids = vpc.value["security_group_ids"]
        subnet_ids         = vpc.value["subnet_ids"]
      }
  }
}
