resource "aws_kendra_index" "kendra_index" {
  description         = var.kendra_index_description
  edition             = var.kendra_index_edition
  name                = var.kendra_index_name
  role_arn            = var.kendra_index_role_arn
  tags                = var.kendra_index_tags
  user_context_policy = var.kendra_index_user_context_policy

  dynamic "capacity_units" {
    for_each = var.kendra_index_capacity_units
      content {
        query_capacity_units   = capacity_units.value["query_capacity_units"]
        storage_capacity_units = capacity_units.value["storage_capacity_units"]
      }
  }
  dynamic "document_metadata_configuration_updates" {
    for_each = var.kendra_index_document_metadata_configuration_updates
      content {
        name = document_metadata_configuration_updates.value["name"]
        type = document_metadata_configuration_updates.value["type"]
        dynamic "relevance" {
          for_each = document_metadata_configuration_updates.value.relevance
            content {
              duration              = relevance.value["duration"]
              freshness             = relevance.value["freshness"]
              importance            = relevance.value["importance"]
              rank_order            = relevance.value["rank_order"]
              values_importance_map = relevance.value["values_importance_map"]
            }
        }
        dynamic "search" {
          for_each = document_metadata_configuration_updates.value.search
            content {
              displayable = search.value["displayable"]
              facetable   = search.value["facetable"]
              searchable  = search.value["searchable"]
              sortable    = search.value["sortable"]
            }
        }
      }
  }
  dynamic "server_side_encryption_configuration" {
    for_each = var.kendra_index_server_side_encryption_configuration
      content {
        kms_key_id = server_side_encryption_configuration.value["kms_key_id"]
      }
  }
  dynamic "user_group_resolution_configuration" {
    for_each = var.kendra_index_user_group_resolution_configuration
      content {
        user_group_resolution_mode = user_group_resolution_configuration.value["user_group_resolution_mode"]
      }
  }
  dynamic "user_token_configurations" {
    for_each = var.kendra_index_user_token_configurations
      content {
        dynamic "json_token_type_configuration" {
          for_each = user_token_configurations.value.json_token_type_configuration
            content {
              group_attribute_field     = json_token_type_configuration.value["group_attribute_field"]
              user_name_attribute_field = json_token_type_configuration.value["user_name_attribute_field"]
            }
        }
        dynamic "jwt_token_type_configuration" {
          for_each = user_token_configurations.value.jwt_token_type_configuration
            content {
              claim_regex               = jwt_token_type_configuration.value["claim_regex"]
              group_attribute_field     = jwt_token_type_configuration.value["group_attribute_field"]
              issuer                    = jwt_token_type_configuration.value["issuer"]
              key_location              = jwt_token_type_configuration.value["key_location"]
              secrets_manager_arn       = jwt_token_type_configuration.value["secrets_manager_arn"]
              url                       = jwt_token_type_configuration.value["url"]
              user_name_attribute_field = jwt_token_type_configuration.value["user_name_attribute_field"]
            }
        }
      }
  }
}
