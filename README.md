# Provisioning an AWS EKS Cluster with Terraform (Self-Managed Node Groups)

A **production-ready Terraform project** that provisions an **Amazon EKS cluster** and the required AWS infrastructure end-to-end, using **self-managed node groups** (EC2 Auto Scaling Group + Launch Template) for maximum control over worker node configuration, scaling behavior, and customization.

---

## 🚀 What This Repository Creates

### 🌐 Networking

* VPC with configurable CIDR
* Public and private subnets across multiple Availability Zones
* Internet Gateway and (optional) NAT Gateway for private subnet egress
* Route tables and subnet associations

### 🔐 Security

* Security groups for:

  * EKS control plane communication
  * Worker nodes (intra-node and control-plane traffic)
* Configurable inbound rules for:

  * SSH access (optional)
  * Kubernetes API access (restricted by CIDR)

### 🆔 Identity & Access Management (IAM)

* EKS Cluster IAM role
* Node IAM role + instance profile for EC2 workers
* Least-privilege IAM policies for:

  * EKS worker node operations
  * CNI networking
  * ECR image pulls
  * CloudWatch logging (optional)

### ☸️ EKS Cluster

* EKS control plane with configurable Kubernetes version
* Cluster endpoint options:

  * Public endpoint (restricted) or private endpoint (optional)
* Core add-ons (optional but recommended):

  * VPC CNI
  * CoreDNS
  * kube-proxy

### 🖥️ Self-Managed Node Groups (Workers)

* EC2 Launch Template for worker node configuration

  * Instance types (configurable)
  * AMI selection (EKS-optimized or custom)
  * Disk size / EBS configuration
  * User-data bootstrap customization
* Auto Scaling Group for:

  * Desired / min / max capacity
  * Rolling updates strategy
* Worker nodes join cluster via `aws-auth` ConfigMap mapping

---

## 🧰 Tech Stack

Terraform, AWS EKS, EC2, Auto Scaling, IAM, VPC, Security Groups, S3 (optional), AWS CLI, kubectl, Kubernetes

---

## 📋 Prerequisites

* Terraform **>= 1.5**
* AWS CLI configured with valid credentials and default region
* kubectl installed
* An existing EC2 key pair (optional, for SSH access to nodes)

---

## 📁 Repository Structure

```
.
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── modules/
│   ├── IAM/        # EKS cluster role, node role, instance profile, policies
│   ├── VPC/        # VPC + Internet Gateway
│   ├── SUBNETS/    # Subnets + route tables/associations (IGW routing)
│   ├── KEYPAIR/    # EC2 key pair for node SSH (optional)
│   └── EKS/        # EKS cluster + self-managed node group (LT/ASG) and bootstrap
└── README.md
```

---

## ⚡ Quick Start

### 1️⃣ Configure variables

```bash
cp terraform.tfvars.example terraform.tfvars
```

Example `terraform.tfvars` (aligns with your `main.tf` inputs):

```hcl
region        = "us-east-1"
cluster_name  = "eks-selfmanaged-demo"
vpc_cidr      = "10.0.0.0/16"

# Subnet CIDRs consumed by modules/SUBNETS
subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]

# Self-managed node group capacity
instance_type = "t3.medium"
des_cap       = 2
min           = 1
max           = 4
```

---

### 2️⃣ Initialize Terraform

```bash
terraform init
```

---

### 3️⃣ Review execution plan

```bash
terraform plan -out tfplan
```

---

### 4️⃣ Apply the configuration

```bash
terraform apply tfplan
```

⏳ The initial apply provisions networking, IAM roles, the EKS control plane, and self-managed worker nodes. EKS control plane creation usually takes **10–15 minutes**, and worker nodes typically join within a few minutes after.

---

## 🔧 Configure kubectl Access

### Update kubeconfig

```bash
aws eks update-kubeconfig --region <REGION> --name <CLUSTER_NAME>
```

### Validate cluster and nodes

```bash
kubectl get nodes -o wide
kubectl get pods -A
```

---

## ✅ Post-Provisioning Verification

* Confirm EKS cluster status in AWS Console
* Verify worker nodes are **Ready** in Kubernetes
* Validate core system pods in `kube-system`
* Confirm IAM role mapping via `aws-auth` ConfigMap

```bash
kubectl describe configmap aws-auth -n kube-system
```

---

## 🧹 Cleanup

To tear down all resources:

```bash
terraform destroy
```
---

## 👤 Author

**Ganasai Palakurthi**
🔗 LinkedIn: [https://www.linkedin.com/in/palakurthi-ganasai/](https://www.linkedin.com/in/palakurthi-ganasai/)
💻 GitHub: [https://github.com/Ganasai-Palakurthi](https://github.com/Ganasai-Palakurthi)

---
