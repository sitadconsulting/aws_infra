output "fsx_s3_access_point_attachment_s3_access_point_alias" {
  description = "S3 access point's alias"
  value       = element(concat(aws_fsx_s3_access_point_attachment.fsx_s3_access_point_attachment.*.s3_access_point_alias, [""]), 0)
}
output "fsx_s3_access_point_attachment_s3_access_point_arn" {
  description = "S3 access point's ARN"
  value       = element(concat(aws_fsx_s3_access_point_attachment.fsx_s3_access_point_attachment.*.s3_access_point_arn, [""]), 0)
}
