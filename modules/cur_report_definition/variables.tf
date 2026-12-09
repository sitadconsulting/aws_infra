variable "cur_report_definition_additional_artifacts" {
  description = " (Required) A list of additional artifacts. Valid values are: REDSHIFT, QUICKSIGHT, ATHENA. When ATHENA exists within additional_artifacts, no other artifact type can be declared and report_versioning must be OVERWRITE_REPORT"
  type        = list(string)
}
variable "cur_report_definition_additional_schema_elements" {
  description = "(Required) A list of schema elements. Valid values are: RESOURCES, SPLIT_COST_ALLOCATION_DATA, MANUAL_DISCOUNT_COMPATIBILITY"
  type        = list(string)
}
variable "cur_report_definition_compression" {
  description = "(Required) Compression format for report. Valid values are: GZIP, ZIP, Parquet. If Parquet is used, then format must also be Parquet"
  type        = string
}
variable "cur_report_definition_format" {
  description = "(Required) Format for report. Valid values are: textORcsv, Parquet. If Parquet is used, then Compression must also be Parquet"
  type        = string
}
variable "cur_report_definition_refresh_closed_reports" {
  description = "(Optional) Set to true to update your reports after they have been finalized if AWS detects charges related to previous months"
  type        = bool
  default     = null
}
variable "cur_report_definition_report_name" {
  description = "(Required) Unique name for the report. Must start with a number/letter and is case sensitive. Limited to 256 characters"
  type        = string
}
variable "cur_report_definition_report_versioning" {
  description = "(Optional) Overwrite the previous version of each report or to deliver the report in addition to the previous versions. Valid values are: CREATE_NEW_REPORT and OVERWRITE_REPORT"
  type        = string
  default     = null
}
variable "cur_report_definition_s3_bucket" {
  description = "(Required) Name of the existing S3 bucket to hold generated reports"
  type        = string
}
variable "cur_report_definition_s3_prefix" {
  description = "(Required) Report path prefix. Limited to 256 characters. May be empty ("") but the resource can then not be modified via the AWS Console"
  type        = string
}
variable "cur_report_definition_s3_region" {
  description = "(Required) Region of the existing S3 bucket to hold generated reports"
  type        = string
}
variable "cur_report_definition_tags" {
  description = "(Optional) Key-value pairs of resource tags to assign"
  type        = map(string)
  default     = {}
}
variable "cur_report_definition_time_unit" {
  description = "(Required) The frequency on which report data are measured and displayed. Valid values are: DAILY, HOURLY, MONTHLY"
  type        = string
}
