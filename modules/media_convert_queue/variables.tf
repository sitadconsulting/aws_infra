variable "media_convert_queue_concurrent_jobs" {
  description = "(Optional) Maximum number of jobs your queue can process concurrently. For on-demand queues, the value you enter is constrained by your service quotas for Maximum concurrent jobs, per on-demand queue and Maximum concurrent jobs, per account. For reserved queues, specify the number of jobs you can process concurrently in your reservation plan instead"
  type        = number
  default     = null
}
variable "media_convert_queue_description" {
  description = "(Optional) Description of the queue"
  type        = string
  default     = null
}
variable "media_convert_queue_name" {
  description = "(Required) Unique identifier describing the queue"
  type        = string
}
variable "media_convert_queue_pricing_plan" {
  description = "(Optional) Whether the pricing plan for the queue is on-demand or reserved. Valid values are ON_DEMAND or RESERVED. Default to ON_DEMAND"
  type        = string
  default     = null
}
variable "media_convert_queue_status" {
  description = "(Optional) Status of the queue. Valid values are ACTIVE or PAUSED. Default value: ACTIVE"
  type        = string
  default     = null
}
variable "media_convert_queue_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "media_convert_queue_reservation_plan_settings" {
  description = "(Optional) Detail pricing plan of the reserved queue"
  type        = list(object({
    commitment     = string
    renewal_type   = string
    reserved_slots = number
  }))
  default     = []
}
