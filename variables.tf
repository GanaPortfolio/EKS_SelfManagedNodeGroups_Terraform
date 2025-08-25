variable "region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "subnet_cidrs" {
  description = "CIDR blocks for subnets"
  type        = list(string)
}

variable "des_cap" {
  description = "Desired capacity of the Auto Scaling Group (number of worker nodes to start with)"
  type        = number
}

variable "min" {
  description = "Minimum number of worker nodes in the Auto Scaling Group"
  type        = number
}

variable "max" {
  description = "Maximum number of worker nodes in the Auto Scaling Group"
  type        = number
}

variable "instance_type" {
  description = "EC2 instance type for the EKS worker nodes"
  type        = string
}
