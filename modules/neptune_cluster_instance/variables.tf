variable "neptune_cluster_instance_apply_immediately" {
  description = "(Optional) Specifies whether any instance modifications are applied immediately, or during the next maintenance window. Default is false"
  type        = bool
  default     = false
}
variable "neptune_cluster_instance_auto_minor_version_upgrade" {
  description = "(Optional) Indicates that minor engine upgrades will be applied automatically to the instance during the maintenance window. Default is true"
  type        = bool
  default     = true
}
variable "neptune_cluster_instance_availability_zone" {
  description = "(Optional) The EC2 Availability Zone that the neptune instance is created in"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_cluster_identifier" {
  description = "(Required) The identifier of the aws_neptune_cluster in which to launch this instance"
  type        = string
}
variable "neptune_cluster_instance_engine" {
  description = "(Optional) The name of the database engine to be used for the neptune instance. Defaults to neptune. Valid Values: neptune"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_engine_version" {
  description = "(Optional) The neptune engine version. Currently configuring this argument has no effect"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_identifier" {
  description = "(Optional, Forces new resource) The identifier for the neptune instance, if omitted, Terraform will assign a random, unique identifier"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_identifier_prefix" {
  description = "(Optional, Forces new resource) Creates a unique identifier beginning with the specified prefix. Conflicts with identifier"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_instance_class" {
  description = "(Required) The instance class to use"
  type        = string
}
variable "neptune_cluster_instance_neptune_subnet_group_name" {
  description = "(Required if publicly_accessible = false, Optional otherwise) A subnet group to associate with this neptune instance. NOTE: This must match the neptune_subnet_group_name of the attached aws_neptune_cluster"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_neptune_parameter_group_name" {
  description = "(Optional) The name of the neptune parameter group to associate with this instance"
  type        = string
  default     = null
}
variable "neptune_cluster_instance_port" {
  description = "(Optional) The port on which the DB accepts connections. Defaults to 8182"
  type        = number
  default     = null
}
variable "neptune_cluster_instance_preferred_backup_window" {
  description = "(Optional) The daily time range during which automated backups are created if automated backups are enabled. Eg: \"04:00-09:00\""
  type        = string
  default     = null
}
variable "neptune_cluster_instance_preferred_maintenance_window" {
  description = "(Optional) The window to perform maintenance in. Syntax: \"ddd:hh24:mi-ddd:hh24:mi\". Eg: \"Mon:00:00-Mon:03:00\""
  type        = string
  default     = null
}
variable "neptune_cluster_instance_promotion_tier" {
  description = "(Optional) Default 0. Failover Priority setting on instance level. The reader who has lower tier has higher priority to get promoter to writer"
  type        = number
  default     = null
}
variable "neptune_cluster_instance_publicly_accessible" {
  description = "(Optional) Bool to control if instance is publicly accessible. Default is false"
  type        = bool
  default     = false
}
variable "neptune_cluster_instance_skip_final_snapshot" {
  description = "(Optional) Determines whether a final DB snapshot is created before the DB instance is deleted"
  type        = bool
  default     = null
}
variable "neptune_cluster_instance_tags" {
  description = "(Optional) A map of tags to assign to the instance"
  type        = map(string)
  default     = {}
}
