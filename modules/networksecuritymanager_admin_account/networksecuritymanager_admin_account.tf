resource "aws_networksecuritymanager_admin_account" "networksecuritymanager_admin_account" {
  account_id = var.networksecuritymanager_admin_account_account_id
  priority   = var.networksecuritymanager_admin_account_priority
  
  dynamic "admin_scope" {
    for_each = var.networksecuritymanager_admin_account_admin_scope
      content {
        dynamic "firewall_type_scope" {
          for_each = admin_scope.value.firewall_type_scope
            content {
              all_firewall_types_enabled = firewall_type_scope.value["all_firewall_types_enabled"]
              firewall_types             = firewall_type_scope.value["firewall_types"]
            }
        }
        dynamic "scope_filter" {
          for_each = admin_scope.value.scope_filter
            content {
              include_all = scope_filter.value["include_all"]
              dynamic "exclude_only" {
                for_each = scope_filter.value.exclude_only
                  content {
                    accounts             = exclude_only.value["accounts"]
                    organizational_units = exclude_only.value["organizational_units"]
                  }
              }
              dynamic "include_only" {
                for_each = scope_filter.value.include_only
                  content {
                    accounts             = include_only.value["accounts"]
                    organizational_units = include_only.value["organizational_units"]
                  }
              }
            }
        }
      }
  }
}
