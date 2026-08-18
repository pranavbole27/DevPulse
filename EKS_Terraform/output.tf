output "cluster_id" {
  value = aws_eks_cluster.pranavbole.id
}

output "node_group_id" {
  value = aws_eks_node_group.pranavbole.id
}

output "vpc_id" {
  value = aws_vpc.pranavbole_vpc.id
}

output "subnet_ids" {
  value = aws_subnet.pranavbole_subnet[*].id
}
