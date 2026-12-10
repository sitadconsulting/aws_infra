resource "aws_fsx_ontap_storage_virtual_machine" "fsx_ontap_storage_virtual_machine" {
  file_system_id                 = var.fsx_ontap_storage_virtual_machine_file_system_id
  name                           = var.fsx_ontap_storage_virtual_machine_name
  root_volume_security_style     = var.fsx_ontap_storage_virtual_machine_root_volume_security_style
  svm_admin_password             = var.fsx_ontap_storage_virtual_machine_svm_admin_password
  tags                           = var.fsx_ontap_storage_virtual_machine_tags 

  dynamic "active_directory_configuration" {
    for_each = var.fsx_ontap_storage_virtual_machine_active_directory_configuration
      content {
        netbios_name = active_directory_configuration.value["netbios_name"]
        dynamic "self_managed_active_directory_configuration" {
          for_each = active_directory_configuration.value.self_managed_active_directory_configuration
            content {
              dns_ips                                = self_managed_active_directory_configuration.value["dns_ips"]
              domain_name                            = self_managed_active_directory_configuration.value["domain_name"]
              file_system_administrators_group       = self_managed_active_directory_configuration.value["file_system_administrators_group"]
              organizational_unit_distinguished_name = self_managed_active_directory_configuration.value["organizational_unit_distinguished_name"]
              password                               = self_managed_active_directory_configuration.value["password"]
              username                               = self_managed_active_directory_configuration.value["username"]
            }
        }
      }
  }
}
