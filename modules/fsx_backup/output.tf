output "fsx_backup_arn" {
  description = "ARN of the backup"
  value       = element(concat(aws_fsx_backup.fsx_backup.*.arn, [""]), 0)
}
output "fsx_backup_id" {
  description = "Identifier of the backup, e.g., fs-12345678"
  value       = element(concat(aws_fsx_backup.fsx_backup.*.id, [""]), 0)
}
output "fsx_backup_kms_key_id" {
  description = "ID of the KMS key used to encrypt the backup of the Amazon FSx file system's data at rest"
  value       = element(concat(aws_fsx_backup.fsx_backup.*.kms_key_id, [""]), 0)
}
output "fsx_backup_owner_id" {
  description = "AWS account identifier that created the file system"
  value       = element(concat(aws_fsx_backup.fsx_backup.*.owner_id, [""]), 0)
}
output "fsx_backup_type" {
  description = "Type of the file system backup"
  value       = element(concat(aws_fsx_backup.fsx_backup.*.type, [""]), 0)
}
