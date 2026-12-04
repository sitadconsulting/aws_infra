variable "organizations_aws_service_access_service_principal" {
  description = "(Required) Service principal of the AWS service to enable. For example, tagpolicies.tag.amazonaws.com. Changing this value will force a new resource"
  type        = string
}
