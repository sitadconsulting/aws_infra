resource "aws_osis_pipeline_endpoint" "osis_pipeline_endpoint" {
  pipeline_arn = var.osis_pipeline_endpoint_pipeline_arn
  
  dynamic "vpc_options" {
    for_each = var.osis_pipeline_endpoint_vpc_options
      content {
        security_group_ids = vpc_options.value["security_group_ids"]
        subnet_ids         = vpc_options.value["subnet_ids"]
      }
  }
}
