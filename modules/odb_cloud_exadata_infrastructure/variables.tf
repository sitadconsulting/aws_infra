variable "odb_cloud_exadata_infrastructure_availability_zone" {
  description = "(Optional) Name of the Availability Zone (AZ) where the Exadata infrastructure is located. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_cloud_exadata_infrastructure_availability_zone_id" {
  description = "(Required) AZ ID of the AZ where the Exadata infrastructure is located. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_cloud_exadata_infrastructure_compute_count" {
  description = "(Optional) Number of compute instances that the Exadata infrastructure is located. Changing this will force terraform to create new resource"
  type        = number
  default     = null
}
variable "odb_cloud_exadata_infrastructure_database_server_type" {
  description = "(Optional) Database server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation. This is a mandatory parameter for Exadata.X11M system shape. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_cloud_exadata_infrastructure_display_name" {
  description = "(Required) User-friendly name for the Exadata infrastructure. Changing this will force terraform to create a new resource"
  type        = string
}
variable "odb_cloud_exadata_infrastructure_shape" {
  description = "(Required) Model name of the Exadata infrastructure. Changing this will force terraform to create new resource"
  type        = string
}
variable "odb_cloud_exadata_infrastructure_storage_count" {
  description = "(Optional) Number of storage servers that are activated for the Exadata infrastructure. Changing this will force terraform to create new resource"
  type        = number
  default     = null
}
variable "odb_cloud_exadata_infrastructure_storage_server_type" {
  description = "(Optional) Storage server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation. This is a mandatory parameter for Exadata.X11M system shape. Changing this will force terraform to create new resource"
  type        = string
  default     = null
}
variable "odb_cloud_exadata_infrastructure_tags" {
  description = "(Optional) Map of tags to assign to the exadata infrastructure"
  type        = map(string)
  default     = {}
}
variable "odb_cloud_exadata_infrastructure_customer_contacts_to_send_to_oci" {
  description = "(Optional) Email addresses of contacts to receive notification from Oracle about maintenance updates for the Exadata infrastructure. Changing this will force terraform to create new resource"
  type        = list(object({
    email = string
  }))
  default     = []
}
variable "odb_cloud_exadata_infrastructure_maintenance_window" {
  description = "(Required) The scheduling details for the maintenance window. Patching and system updates take place during the maintenance window"
  type        = list(object({
    custom_action_timeout_in_mins    = number
    hours_of_day                     = optional(list(number))
    is_custom_action_timeout_enabled = bool
    lead_time_in_weeks               = optional(number)
    patching_mode                    = string
    preference                       = string
    weeks_of_month                   = optional(list(number))
    days_of_week                     = optional(list(object({
      name = string
    })), [])
    months                           = optional(list(object({
      name = string
    })), []) 
  }))
}
