output "eks_cluster" {
  value = module.eks.cluster_endpoint
}

output "eks_node_group" {
  value = module.eks.node_group_name
}