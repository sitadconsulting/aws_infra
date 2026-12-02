resource "aws_networksecuritymanager_scope" "networksecuritymanager_scope" {
  description            = var.networksecuritymanager_scope_description
  is_published           = var.networksecuritymanager_scope_is_published
  name                   = var.networksecuritymanager_scope_name
  specialized_scope_type = var.networksecuritymanager_scope_specialized_scope_type
  tags                   = var.networksecuritymanager_scope_tags

  dynamic "scope_configuration" {
    for_each = var.networksecuritymanager_scope_scope_configuration
      content {
        dynamic "account_filter" {
          for_each = scope_configuration.value.account_filter
            content {
              include_all = account_filter.value["include_all"]
              dynamic "exclude" {
                for_each = account_filter.value.exclude
                  content {
                    account_ids          = exclude.value["account_ids"]
                    organizational_units = exclude.value["organizational_units"]
                  }
              }
              dynamic "include" {
                for_each = account_filter.value.include
                  content {
                    account_ids          = include.value["account_ids"]
                    organizational_units = include.value["organizational_units"]
                  }
              }
            }
        }
        dynamic "resource_scope" {
          for_each = scope_configuration.value.resource_scope
            content {
              include_all   = resource_scope.value["include_all"]
              resource_type = resource_scope.value["resource_type"]
              dynamic "exclude" {
                for_each = resource_scope.value.exclude
                  content {
                    explicit_arns = exclude.value["explicit_arns"]
                    dynamic "expression" {
                      for_each = exclude.value.expression
                        content {
                          dynamic "and" {
                            for_each = expression.value.and
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                          dynamic "criteria" {
                            for_each = expression.value.criteria
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                          dynamic "not" {
                            for_each = expression.value.not
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                          dynamic "or" {
                            for_each = expression.value.or
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                        }
                    }
                  }
              }
              dynamic "include" {
                for_each = resource_scope.value.include
                  content {
                    explicit_arns = include.value["explicit_arns"]
                    dynamic "expression" {
                      for_each = include.value.expression
                        content {
                          dynamic "and" {
                            for_each = expression.value.and
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                          dynamic "criteria" {
                            for_each = expression.value.criteria
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                          dynamic "not" {
                            for_each = expression.value.not
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                          dynamic "or" {
                            for_each = expression.value.or
                              content {
                                tags = and.value["tags"]
                                dynamic "alb_config" {
                                  for_each = and.value.alb_config
                                    content {
                                      ip_address_type = alb_config.value["ip_address_type"]
                                      scheme          = alb_config.value["scheme"]
                                    }
                                }
                              }
                          }
                        }
                    }
                  }
              }
            }
        }
      }
  }
}
