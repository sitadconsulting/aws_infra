output "neptunegraph_graph_arn" {
  description = "Graph resource ARN"
  value       = element(concat(aws_neptunegraph_graph.neptunegraph_graph.*.arn, [""]), 0)
}
output "neptunegraph_graph_endpoint" {
  description = "The connection endpoint for the graph. For example: g-12a3bcdef4.us-east-1.neptune-graph.amazonaws.com"
  value       = element(concat(aws_neptunegraph_graph.neptunegraph_graph.*.endpoint, [""]), 0)
}
output "neptunegraph_graph_id" {
  description = "The auto-generated ID assigned by the service"
  value       = element(concat(aws_neptunegraph_graph.neptunegraph_graph.*.id, [""]), 0)
}
