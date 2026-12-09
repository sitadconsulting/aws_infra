resource "aws_medialive_multiplex" "medialive_multiplex" {
  availability_zones = var.medialive_multiplex_availability_zones
  name               = var.medialive_multiplex_name 
  start_multiplex    = var.medialive_multiplex_start_multiplex
  tags               = var.medialive_multiplex_tags

  dynamic "multiplex_settings" {
    for_each = var.medialive_multiplex_multiplex_settings
      content {
        maximum_video_buffer_delay_milliseconds = multiplex_settings.value["maximum_video_buffer_delay_milliseconds"]
        transport_stream_bitrate                = multiplex_settings.value["transport_stream_bitrate"]
        transport_stream_id                     = multiplex_settings.value["transport_stream_id"]
        transport_stream_reserved_bitrate       = multiplex_settings.value["transport_stream_reserved_bitrate"]
      }
  }
}
