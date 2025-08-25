provider "aws" {
  region = var.region
}

module "iam" {
  source = "./modules/IAM"
  cluster_name = var.cluster_name
}

module "vpc" {
  source = "./modules/VPC"
  vpc_cidr = var.vpc_cidr
  cluster_name = var.cluster_name
}

module "subnets" {
  source = "./modules/SUBNETS"
  vpc_id = module.vpc.vpc_id
  igwy_id = module.vpc.igwy_id
  subnet_cidrs = var.subnet_cidrs
  cluster_name = var.cluster_name
}

module "keypair" {
  source = "./modules/KEYPAIR"
}

module "eks" {
  source = "./modules/EKS"
  cluster_name = var.cluster_name
  eks_cluster_role = module.iam.cluster_iam_role
  eks_cluster_policy = module.iam.cluster_policy_name
  iam_instance_profile = module.iam.instance_profile
  subnet_id = module.subnets.subnet_id
  keypair = module.keypair.key_name
  des_cap       = var.des_cap
  min           = var.min
  max           = var.max
  instance_type = var.instance_type
}