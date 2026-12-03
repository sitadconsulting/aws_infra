resource "aws_odb_cloud_exadata_infrastructure" "odb_cloud_exadata_infrastructure" {
  availability_zone    = var.odb_cloud_exadata_infrastructure_availability_zone
  availability_zone_id = var.odb_cloud_exadata_infrastructure_availability_zone_id
  compute_count        = var.odb_cloud_exadata_infrastructure_compute_count
  database_server_type = var.odb_cloud_exadata_infrastructure_database_server_type 
  display_name         = var.odb_cloud_exadata_infrastructure_display_name
  shape                = var.odb_cloud_exadata_infrastructure_shape
  storage_count        = var.odb_cloud_exadata_infrastructure_storage_count
  storage_server_type  = var.odb_cloud_exadata_infrastructure_storage_server_type
  tags                 = var.odb_cloud_exadata_infrastructure_tags


  dynamic "customer_contacts_to_send_to_oci" {
    for_each = var.odb_cloud_exadata_infrastructure_customer_contacts_to_send_to_oci
      content {
        email = customer_contacts_to_send_to_oci.value["email"]
      }
  }
  dynamic "maintenance_window" {
     for_each = var.odb_cloud_exadata_infrastructure_maintenance_window
       content {
         custom_action_timeout_in_mins    = maintenance_window.value["custom_action_timeout_in_mins"]
         hours_of_day                     = maintenance_window.value["hours_of_day"]
         is_custom_action_timeout_enabled = maintenance_window.value["is_custom_action_timeout_enabled"]
         lead_time_in_weeks               = maintenance_window.value["lead_time_in_weeks"]
         patching_mode                    = maintenance_window.value["patching_mode"]
         preference                       = maintenance_window.value["preference"]
         weeks_of_month                   = maintenance_window.value["weeks_of_month"]
         dynamic "days_of_week" {
           for_each = maintenance_window.value.days_of_week
             content {
               name = days_of_week.value["name"]
             }
         }
         dynamic "months" {
           for_each = maintenance_window.value.months
             content {
               name = months.value["name"]
             }
         }
       }
   }
}
