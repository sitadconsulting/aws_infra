variable "odb_cloud_autonomous_vm_cluster_autonomous_data_storage_size_in_tbs" {
  description = " (Required) Data storage size allocated for Autonomous Databases in the Autonomous VM cluster, in TB. Changing this will force terraform to create new resource"
  type        = number
}
variable "odb_cloud_autonomous_vm_cluster_cloud_exadata_infrastructure_arn" {
  description = "(Optional) Exadata infrastructure ARN. Changing this will force Terraform to create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_cloud_exadata_infrastructure_id" {
  description = "(Optional) Exadata infrastructure ID. Changing this will force Terraform to create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_cpu_core_count_per_node" {
  description = "(Required) Number of CPU cores enabled per node in the Autonomous VM cluster. Changing this will force terraform to create new resource"
  type        = number
}
variable "odb_cloud_autonomous_vm_cluster_db_servers" {
  description = "(Required) Database servers in the Autonomous VM cluster. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_cloud_autonomous_vm_cluster_description" {
  description = "(Optional) Description of the Autonomous VM cluster"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_display_name" {
  description = "(Required) Display name of the Autonomous VM cluster. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_cloud_autonomous_vm_cluster_is_mtls_enabled_vm_cluster" {
  description = "(Optional) Whether mutual TLS (mTLS) authentication is enabled for the Autonomous VM cluster. Changing this will force terraform to create new resource"
  type        = bool
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_license_model" {
  description = "(Optional) License model for the Autonomous VM cluster. Valid values are LICENSE_INCLUDED or BRING_YOUR_OWN_LICENSE. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_memory_per_oracle_compute_unit_in_gbs" {
  description = "(Required) Amount of memory allocated per Oracle Compute Unit, in GB. Changing this will force terraform to create new resource"
  type        = number
}
variable "odb_cloud_autonomous_vm_cluster_odb_network_arn" {
  description = "(Optional) ARN of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_odb_network_id" {
  description = "(Optional) Unique identifier of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Changing this will create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_scan_listener_port_non_tls" {
  description = "(Required) SCAN listener port for non-TLS (TCP) protocol. The default is 1521. Changing this will force terraform to create new resource"
  type        = number
}
variable "odb_cloud_autonomous_vm_cluster_scan_listener_port_tls" {
  description = "(Required) SCAN listener port for TLS (TCP) protocol. The default is 2484. Changing this will force terraform to create new resource"
  type        = number
}
variable "odb_cloud_autonomous_vm_cluster_tags" {
  description = "(Optional) Map of tags to assign to the exadata infrastructure"
  type        = map(string)
  default     = {}
}
variable "odb_cloud_autonomous_vm_cluster_time_zone" {
  description = "(Optional) Time zone of the Autonomous VM cluster. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_cloud_autonomous_vm_cluster_total_container_databases" {
  description = "(Required) Total number of Autonomous Container Databases that can be created with the allocated local storage. Changing this will force terraform to create new resource"
  type        = number
}
variable "odb_cloud_autonomous_vm_cluster_maintenance_window" {
  description = "(Required) Maintenance window of the Autonomous VM cluster. Changing this will force terraform to create new resource"
  type        = list(object({
    hours_of_day       = optional(list(number))
    lead_time_in_weeks = optional(number)
    preference         = string
    weeks_of_month     = optional(list(number))
    days_of_week       = optional(list(object({
      name = string
    })), [])
    months             = optional(list(object({
      name = string
    })), []) 
  }))
}
