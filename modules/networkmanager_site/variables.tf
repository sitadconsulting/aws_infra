variable "networkmanager_site_description" {
  description = "(Optional) Description of the Site"
  type        = string
  default     = null
}
variable "networkmanager_site_global_network_id" {
  description = "(Required) ID of the Global Network to create the site in"
  type        = string
}
variable "networkmanager_site_tags" {
  description = "(Optional) Key-value tags for the Site"
  type        = map(string)
  default     = {}
}
variable "networkmanager_site_location" {
  description = "(Optional) Site location"
  type        = list(object({
    address   = optional(string)
    latitude  = optional(string)
    longitude = optional(string)
  }))
  default     = []
}
