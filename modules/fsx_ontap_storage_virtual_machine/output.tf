output "fsx_ontap_storage_virtual_machine_arn" {
  description = "ARN of the storage virtual machine"
  value       = element(concat(aws_fsx_ontap_storage_virtual_machine.fsx_ontap_storage_virtual_machine.*.arn, [""]), 0)
}
output "fsx_ontap_storage_virtual_machine_endpoints" {
  description = "Endpoints that are used to access data or to manage the storage virtual machine using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror"
  value       = element(concat(aws_fsx_ontap_storage_virtual_machine.fsx_ontap_storage_virtual_machine.*.endpoints, [""]), 0)
}
output "fsx_ontap_storage_virtual_machine_id" {
  description = "Identifier of the storage virtual machine, e.g., svm-12345678"
  value       = element(concat(aws_fsx_ontap_storage_virtual_machine.fsx_ontap_storage_virtual_machine.*.id, [""]), 0)
}
output "fsx_ontap_storage_virtual_machine_subtype" {
  description = "SVM's subtype, e.g. DEFAULT"
  value       = element(concat(aws_fsx_ontap_storage_virtual_machine.fsx_ontap_storage_virtual_machine.*.subtype, [""]), 0)
}
output "fsx_ontap_storage_virtual_machine_uuid" {
  description = "SVM's UUID (universally unique identifier)"
  value       = element(concat(aws_fsx_ontap_storage_virtual_machine.fsx_ontap_storage_virtual_machine.*.uuid, [""]), 0)
}
