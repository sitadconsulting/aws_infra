variable "networkmanager_global_network_description" {
  description = "(Optional) Description of the Global Network"
  type        = string
  default     = null
}
variable "networkmanager_global_network_tags" {
  description = "(Optional) Key-value tags for the Global Network"
  type        = map(string)
  default     = {}
}
