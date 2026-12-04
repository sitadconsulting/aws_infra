variable "odb_iam_role_association_aws_integration" {
  description = "(Required) AWS integration configuration for the IAM role association. Valid value: KmsTde"
  type        = string
}
variable "odb_iam_role_association_iam_role_arn" {
  description = "(Required) IAM role ARN to associate"
  type        = string
}
variable "odb_iam_role_association_resource_arn" {
  description = "(Required) Oracle Database@AWS resource ARN to associate the IAM role with"
  type        = string
}
