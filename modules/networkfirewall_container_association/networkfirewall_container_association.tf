resource "aws_networkfirewall_container_association" "networkfirewall_container_association" {
  container_association_name = var.networkfirewall_container_association_container_association_name
  description                = var.networkfirewall_container_association_description
  tags                       = var.networkfirewall_container_association_tags
  type                       = var.networkfirewall_container_association_type

  dynamic "container_monitoring_configuration" {
    for_each = var.networkfirewall_container_association_container_monitoring_configuration
      content {
        cluster_arn = container_monitoring_configuration.value["cluster_arn"]
        dynamic "attribute_filter" {
          for_each = container_monitoring_configuration.value.attribute_filter
            content {
              key   = attribute_filter.value["key"]
              value = attribute_filter.value["value"]
            }
        }
      }
  }
}
