variable "odb_network_availability_zone" {
  description = "(Optional) Name of the Availability Zone (AZ) where the odb network is located. Changing this will force terraform to create new resource. Make sure availability_zone maps correctly with availability_zone_id"
  type        = string
  default     = null
}
variable "odb_network_availability_zone_id" {
  description = "(Required) AZ ID of the AZ where the ODB network is located. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_network_backup_subnet_cidr" {
  description = "(Required) CIDR range of the backup subnet for the ODB network. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_network_client_subnet_cidr" {
  description = "(Required) CIDR notation for the network resource. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_network_cross_region_s3_restore_sources_access" {
  description = "(Optional) List of regions enabled for cross-region restore in the ODB network"
  type        = list(string)
  default     = null
}
variable "odb_network_custom_domain_name" {
  description = "(Optional) Name of the custom domain that the network is located. custom_domain_name and default_dns_prefix both can't be given. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_network_default_dns_prefix" {
  description = "(Optional) Default DNS prefix for the network resource. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_network_delete_associated_resources" {
  description = "(Optional) If set to true deletes associated OCI resources. Default false"
  type        = bool
  default     = null
}
variable "odb_network_display_name" {
  description = "(Required) User-friendly name for the odb network. Changing this will force terraform to create a new resource"
  type        = string
}
variable "odb_network_kms_access" {
  description = "(Optional) Configuration for KMS access from the ODB network"
  type        = string
  default     = null
} 
variable "odb_network_kms_policy_document" {
  description = "(Optional) Endpoint policy for KMS access from the ODB network"
  type        = string
  default     = null
}
variable "odb_network_s3_access" {
  description = "(Required) Configuration for Amazon S3 access from the ODB"
  type        = string
}
variable "odb_network_s3_policy_document" {
  description = "(Optional) Endpoint policy for Amazon S3 access from the ODB network"
  type        = string
  default     = null
}
variable "odb_network_sts_access" {
  description = "(Optional) Configuration for STS access from the ODB network"
  type        = string
  default     = null
}
variable "odb_network_sts_policy_document" {
  description = "(Optional) Endpoint policy for STS access from the ODB network"
  type        = string
  default     = null
}
variable "odb_network_tags" {
  description = "(Optional) Map of tags to assign to the exadata infrastructure"
  type        = map(string)
  default     = {}
}
variable "odb_network_zero_etl_access" {
  description = "(Required) Configuration for Zero-ETL access from the ODB network"
  type        = string
}
