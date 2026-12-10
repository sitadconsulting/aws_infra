variable "fsx_ontap_storage_virtual_machine_file_system_id" {
  description = "(Required) ID of the Amazon FSx ONTAP File System that this SVM will be created on"
  type        = string
}
variable "fsx_ontap_storage_virtual_machine_name" {
  description = "(Required) Name of the SVM. You can use a maximum of 47 alphanumeric characters, plus the underscore (_) special character"
  type        = string
}
variable "fsx_ontap_storage_virtual_machine_root_volume_security_style" {
  description = "(Optional) Root volume security style. Valid values are UNIX, NTFS, and MIXED. All volumes created under this SVM will inherit the root security style unless the security style is specified on the volume. Default value is UNIX"
  type        = string
  default     = null
}
variable "fsx_ontap_storage_virtual_machine_svm_admin_password" {
  description = "(Optional) Password to use when logging on to the SVM using a secure shell (SSH) connection to the SVM's management endpoint. Doing so enables you to manage the SVM using the NetApp ONTAP CLI or REST API. If you do not specify a password, you can still use the file system's fsxadmin user to manage the SVM"
  type        = string
  default     = null
}
variable "fsx_ontap_storage_virtual_machine_tags" {
  description = "(Optional) Map of tags to assign to the storage virtual machine"
  type        = map(string)
  default     = {}
}
variable "fsx_ontap_storage_virtual_machine_active_directory_configuration" {
  description = "(Optional) Configuration block that Amazon FSx uses to join the FSx ONTAP Storage Virtual Machine(SVM) to your Microsoft Active Directory (AD) directory"
  type        = list(object({
    netbios_name                                = optional(string) 
    self_managed_active_directory_configuration = optional(list(object({
      dns_ips                                = list(string)
      domain_name                            = string
      file_system_administrators_group       = optional(string)
      organizational_unit_distinguished_name = optional(string)
      password                               = string
      username                               = string
    })), [])
  }))
  default     = []
}
