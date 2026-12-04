resource "aws_odb_network" "odb_network" {
  availability_zone                      = var.odb_network_availability_zone
  availability_zone_id                   = var.odb_network_availability_zone_id
  backup_subnet_cidr                     = var.odb_network_backup_subnet_cidr
  client_subnet_cidr                     = var.odb_network_client_subnet_cidr
  cross_region_s3_restore_sources_access = var.odb_network_cross_region_s3_restore_sources_access
  custom_domain_name                     = var.odb_network_custom_domain_name
  default_dns_prefix                     = var.odb_network_default_dns_prefix
  delete_associated_resources            = var.odb_network_delete_associated_resources
  display_name                           = var.odb_network_display_name
  kms_access                             = var.odb_network_kms_access
  kms_policy_document                    = var.odb_network_kms_policy_document
  s3_access                              = var.odb_network_s3_access
  s3_policy_document                     = var.odb_network_s3_policy_document
  sts_access                             = var.odb_network_sts_access
  sts_policy_document                    = var.odb_network_sts_policy_document
  tags                                   = var.odb_network_tags
  zero_etl_access                        = var.odb_network_zero_etl_access
}
