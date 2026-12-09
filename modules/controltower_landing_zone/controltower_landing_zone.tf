resource "aws_controltower_landing_zone" "controltower_landing_zone" {
  manifest_json     = var.controltower_landing_zone_manifest_json 
  remediation_types = var.controltower_landing_zone_remediation_types
  version           = var.controltower_landing_zone_version
  tags              = var.controltower_landing_zone_tags
}
