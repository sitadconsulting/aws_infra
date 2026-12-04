variable "organizations_delegated_administrator_account_id" {
  description = "(Required) Account ID number of the member account in the organization to register as a delegated administrator"
  type        = string
}
variable "organizations_delegated_administrator_service_principal" {
  description = "(Required) Service principal of the AWS service for which you want to make the member account a delegated administrator"
  type        = string
}
