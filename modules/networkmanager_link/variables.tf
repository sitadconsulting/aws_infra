variable "networkmanager_link_description" {
  description = "(Optional) Description of the link"
  type        = string
  default     = null
}
variable "networkmanager_link_global_network_id" {
  description = "(Required) ID of the global network"
  type        = string
}
variable "networkmanager_link_provider_name" {
  description = "(Optional) Provider of the link"
  type        = string
  default     = null
}
variable "networkmanager_link_site_id" {
  description = "(Required) ID of the site"
  type        = string
}
variable "networkmanager_link_tags" {
  description = "(Optional) Key-value tags for the link"
  type        = map(string)
  default     = {}
}
variable "networkmanager_link_type" {
  description = "(Optional) Type of the link"
  type        = string
  default     = null
}
variable "networkmanager_link_bandwidth" {
  description = "(Required) Upload speed and download speed in Mbps"
  type        = list(object({
    download_speed = optional(number)
    upload_speed   = optional(number)
  }))
}
