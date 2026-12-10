resource "aws_fsx_s3_access_point_attachment" "fsx_s3_access_point_attachment" {
  name            = var.fsx_s3_access_point_attachment_name
  type            = var.fsx_s3_access_point_attachment_type
  
  dynamic "ontap_configuration" {
    for_each = var.fsx_s3_access_point_attachment_ontap_configuration
      content {
        volume_id = ontap_configuration.value["volume_id"]
        dynamic "file_system_identity" {
          for_each = ontap_configuration.value.file_system_identity
            content {
              type = file_system_identity.value["type"]
              dynamic "unix_user" {
                for_each = file_system_identity.value.unix_user
                  content {
                    name = unix_user.value["name"]
                  }
              }
              dynamic "windows_user" {
                for_each = file_system_identity.value.windows_user
                  content {
                    name = windows_user.value["name"]
                  }
              }
            }
        }
      }
  }
  dynamic "openzfs_configuration" {
    for_each = var.fsx_s3_access_point_attachment_openzfs_configuration
      content {
        volume_id = openzfs_configuration.value["volume_id"]
        dynamic "file_system_identity" {
          for_each = openzfs_configuration.value.file_system_identity
            content {
              type = file_system_identity.value["type"]
              dynamic "posix_user" {
                for_each = file_system_identity.value.posix_user
                  content {
                    gid            = posix_user.value["gid"]
                    secondary_gids = posix_user.value["secondary_gids"]
                    uid            = posix_user.value["uid"]
                  }
              }
            }
        }
      }
  }
  dynamic "s3_access_point" {
    for_each = var.fsx_s3_access_point_attachment_s3_access_point
      content {
        policy = s3_access_point.value["policy"]
        dynamic "vpc_configuration" {
          for_each = s3_access_point.value.vpc_configuration
            content {
              vpc_id = vpc_configuration.value["vpc_id"]
            }
        }
      }
  }
}
