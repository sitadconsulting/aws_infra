resource "aws_networkfirewall_tls_inspection_configuration" "networkfirewall_tls_inspection_configuration" {
  description = var.networkfirewall_tls_inspection_configuration_description
  name        = var.networkfirewall_tls_inspection_configuration_name
  
  dynamic "encryption_configuration" {
    for_each = var.networkfirewall_tls_inspection_configuration_encryption_configuration
      content {
        key_id = encryption_configuration.value["key_id"]
        type   = encryption_configuration.value["type"]
      }
  }
  dynamic "tls_inspection_configuration" {
    for_each = var.networkfirewall_tls_inspection_configuration_tls_inspection_configuration
      content {
        dynamic "server_certificate_configuration" {
          for_each = tls_inspection_configuration.value.server_certificate_configuration
            content {
              certificate_authority_arn           = server_certificate_configuration.value["certificate_authority_arn"]
              dynamic "check_certificate_revocation_status" {
                for_each = server_certificate_configuration.value.check_certificate_revocation_status
                  content {
                    revoked_status_action = check_certificate_revocation_status.value["revoked_status_action"]
                    unknown_status_action = check_certificate_revocation_status.value["unknown_status_action"]
                  }
              }
              dynamic "scope" {
                for_each = server_certificate_configuration.value.scope
                  content {
                    protocols = scope.value["protocols"]
                    dynamic "destination" {
                      for_each = scope.value.destination
                        content {
                          address_definition = destination.value["address_definition"]
                        }
                    } 
                    dynamic "destination_ports" {
                      for_each = scope.value.destination_ports
                        content {
                          from_ports = destination_ports.value["from_ports"]
                          to_ports   = destination_ports.value["to_ports"]
                        }
                    }
                    dynamic "source" {
                      for_each = scope.value.source
                        content {
                          address_definition = source.value["address_definition"]
                        }
                    }
                    dynamic "source_ports" {
                      for_each = scope.value.source_ports
                        content {
                          from_ports = source_ports.value["from_ports"]
                          to_ports   = source_ports.value["to_ports"]
                        }
                    }
                  }
              }
              dynamic "server_certificate" {
                for_each = server_certificate_configuration.value.server_certificate
                  content {
                    resource_arn = server_certificate.value["resource_arn"]
                  }
              }
            }
        }
      }
  }
}
