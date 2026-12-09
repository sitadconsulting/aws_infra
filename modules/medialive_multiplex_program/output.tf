output "medialive_multiplex_program_id" {
  description = "ID of the MultiplexProgram"
  value       = element(concat(aws_medialive_multiplex_program.medialive_multiplex_program.*.id, [""]), 0)
}
