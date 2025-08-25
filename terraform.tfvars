region = "us-east-2"
cluster_name = "sample-eks-cluster"
vpc_cidr = "10.0.0.0/16"
subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
des_cap       = 2
min           = 1
max           = 3
instance_type = "t3.medium"
