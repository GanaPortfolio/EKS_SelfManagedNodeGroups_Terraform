output "cluster_iam_role" {
  description = "IAM role name associated with EKS cluster"
  value       = aws_iam_role.eks_cluster_role.arn
}

output "cluster_policy_name" {
  description = "IAM role policy associated with the cluster"
  value = aws_iam_role_policy_attachment.eks_cluster_policy
}

output "instance_profile" {
  value = aws_iam_instance_profile.eks_node_instance_profile.arn
}