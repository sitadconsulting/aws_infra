resource "aws_neptunegraph_private_graph_endpoint" "neptunegraph_private_graph_endpoint" {
  graph_identifier       = var.neptunegraph_private_graph_endpoint_graph_identifier
  subnet_ids             = var.neptunegraph_private_graph_endpoint_subnet_ids
  vpc_id                 = var.neptunegraph_private_graph_endpoint_vpc_id
  vpc_security_group_ids = var.neptunegraph_private_graph_endpoint_vpc_security_group_ids
}
