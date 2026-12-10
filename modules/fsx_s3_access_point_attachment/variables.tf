variable "fsx_s3_access_point_attachment_name" {
  description = "(Required) Name of the S3 access point"
  type        = string
}
variable "fsx_s3_access_point_attachment_type" {
  description = "(Required) Type of S3 access point. Valid values: ONTAP, OPENZFS"
  type        = string
}
variable "fsx_s3_access_point_attachment_ontap_configuration" {
  description = "(Optional) Configuration to use when creating and attaching an S3 access point to an FSx for NetApp ONTAP volume. Exactly one of ontap_configuration or openzfs_configuration must be specified"
  type        = list(object({
    volume_id            = string
    file_system_identity = list(object({
      type         = string 
      unix_user    = optional(list(object({
        name = string
      })), [])
      windows_user = optional(list(object({
        name = string
      })), [])
    }))
  }))
  default     = []
}
variable "fsx_s3_access_point_attachment_openzfs_configuration" {
  description = "(Optional) Configuration to use when creating and attaching an S3 access point to an FSx for OpenZFS volume. Exactly one of ontap_configuration or openzfs_configuration must be specified"
  type        = list(object({
    volume_id            = string 
    file_system_identity = list(object({
      type       = string
      posix_user = list(object({
        gid            = number
        secondary_gids = optional(number)
        uid            = number
      }))
    }))
  }))
  default     = []
}
variable "fsx_s3_access_point_attachment_s3_access_point" {
  description = "(Optional) S3 access point configuration"
  type        = list(object({
    policy            = optional(string)
    vpc_configuration = optional(list(object({
      vpc_id = optional(string)
    })), [])
  }))
  default     = []
}
