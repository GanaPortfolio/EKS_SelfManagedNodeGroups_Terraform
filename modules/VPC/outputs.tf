output "vpc_id" {
  value = aws_vpc.eks_vpc.id
}

output "igwy_id" {
  value = aws_internet_gateway.eks_igw.id
}