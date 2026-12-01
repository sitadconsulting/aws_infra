variable "networkmanager_device_description" {
  description = "(Optional) Description of the device"
  type        = string
  default     = null
}
variable "networkmanager_device_global_network_id" {
  description = "(Required) ID of the global network"
  type        = string
}
variable "networkmanager_device_model" {
  description = "(Optional) Model of device"
  type        = string
  default     = null
}
variable "networkmanager_device_serial_number" {
  description = "(Optional) Serial number of the device"
  type        = string
  default     = null
}
variable "networkmanager_device_site_id" {
  description = "(Optional) ID of the site"
  type        = string
  default     = null
}
variable "networkmanager_device_tags" {
  description = "(Optional) Key-value tags for the device"
  type        = map(string)
  default     = {}
}
variable "networkmanager_device_type" {
  description = "(Optional) Type of device"
  type        = string
  default     = null
}
variable "networkmanager_device_vendor" {
  description = "(Optional) Vendor of the device"
  type        = string
  default     = null
}
variable "networkmanager_device_aws_location" {
  description = "(Optional) AWS location of the device"
  type        = list(object({
    subnet_arn = optional(string)
    zone       = optional(string)
  }))
  default     = []
}
variable "networkmanager_device_location" {
  description = "(Optional) Location of the device"
  type        = list(object({
    address   = optional(string)
    latitude  = optional(string)
    longitude = optional(string)
  }))
  default     = []
}
