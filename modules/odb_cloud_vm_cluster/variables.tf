variable "odb_cloud_vm_cluster_cloud_exadata_infrastructure_arn" {
  description = "(Optional) ARN of the Exadata infrastructure for this VM cluster. Changing this will create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_cloud_exadata_infrastructure_id" {
  description = "(Optional) Unique identifier of the Exadata infrastructure for this VM cluster. Changing this will create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_cluster_name" {
  description = "(Optional) Name of the Grid Infrastructure (GI) cluster. Changing this will create a new resource"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_cpu_core_count" {
  description = "(Required) Number of CPU cores to enable on the VM cluster. Changing this will create a new resource"
  type        = number
}
variable "odb_cloud_vm_cluster_data_storage_size_in_tbs" {
  description = "(Required) Size of the data disk group, in terabytes (TBs), to allocate for the VM cluster. Changing this will create a new resource"
  type        = number
}
variable "odb_cloud_vm_cluster_db_node_storage_size_in_gbs" {
  description = "(Optional) Amount of local node storage, in gigabytes (GBs), to allocate for the VM cluster. Changing this will create a new resource"
  type        = number
  default     = null
}
variable "odb_cloud_vm_cluster_db_servers" {
  description = "(Required) List of database servers for the VM cluster. Changing this will create a new resource"
  type        = list(string)
}
variable "odb_cloud_vm_cluster_display_name" {
  description = "(Required) User-friendly name for the VM cluster. Changing this will create a new resource"
  type        = string
}
variable "odb_cloud_vm_cluster_gi_version" {
  description = "(Required) Valid Oracle Grid Infrastructure (GI) software version. To get valid values, use the ListGiVersions operation for the Exadata infrastructure shape. Example: 19.0.0.0. Changing this creates a new resource. Prefer to provide odb:input_gi_version tag. If odb:input_gi_version tag is provided, its value must exactly match gi_version, otherwise Terraform returns an error"
  type        = string
}
variable "odb_cloud_vm_cluster_hostname_prefix" {
  description = "(Required) Host name prefix for the VM cluster. Constraints: - Can't be \"localhost\" or \"hostname\". - Can't contain \"-version\". - Maximum length of the combined hostname and domain is 63 characters. - Hostname must be unique within the subnet. Changing this will create a new resource"
  type        = string
}
variable "odb_cloud_vm_cluster_is_local_backup_enabled" {
  description = "(Optional) Whether to enable database backups to local Exadata storage for the VM cluster. Changing this will create a new resource"
  type        = bool
  default     = null
}
variable "odb_cloud_vm_cluster_is_sparse_diskgroup_enabled" {
  description = "(Optional) Whether to create a sparse disk group for the VM cluster. Changing this will create a new resource"
  type        = bool
  default     = null
}
variable "odb_cloud_vm_cluster_license_model" {
  description = "(Optional) Oracle license model to apply to the VM cluster. Default: LICENSE_INCLUDED. Changing this will create a new resource"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_memory_size_in_gbs" {
  description = "(Optional) Amount of memory, in gigabytes (GBs), to allocate for the VM cluster. Changing this will create a new resource"
  type        = number
  default     = null
}
variable "odb_cloud_vm_cluster_odb_network_arn" {
  description = "(Optional) ARN of the ODB network for the VM cluster. Changing this will create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_odb_network_id" {
  description = "(Optional) Unique identifier of the ODB network for the VM cluster. Changing this will create a new resource. Either the combination of cloud_exadata_infrastructure_id and odb_network_id or cloud_exadata_infrastructure_arn and odb_network_arn must be used"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_scan_listener_port_tcp" {
  description = "(Optional) Port number for TCP connections to the single client access name (SCAN) listener. Valid values: 1024–8999, except 2484, 6100, 6200, 7060, 7070, 7085, and 7879. Default: 1521. Changing this will create a new resource"
  type        = number
  default     = null
}
variable "odb_cloud_vm_cluster_ssh_public_keys" {
  description = "(Required) Public key portion of one or more key pairs used for SSH access to the VM cluster. Changing this will create a new resource"
  type        = string
}
variable "odb_cloud_vm_cluster_tags" {
  description = "(Optional) Map of tags to assign to the exadata infrastructure"
  type        = map(string)
  default     = {}
}
variable "odb_cloud_vm_cluster_timezone" {
  description = "(Optional) Configured time zone of the VM cluster. Changing this will create a new resource"
  type        = string
  default     = null
}
variable "odb_cloud_vm_cluster_data_collection_options" {
  description = "(Required) Set of preferences for the various diagnostic collection options for the VM cluster"
  type        = list(object({
    is_diagnostics_events_enabled = bool
    is_health_monitoring_enabled  = bool
    is_incident_logs_enabled      = bool
  }))
}
