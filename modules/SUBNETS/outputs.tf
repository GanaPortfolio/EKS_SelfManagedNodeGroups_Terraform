output "subnet_id" {
  value = aws_subnet.eks_subnets[*].id
}