# AWS EKS Platform – Terraform

Production-ready AWS EKS infrastructure provisioned using **Terraform**, following best practices for **modular design**, **environment separation**, and **cloud-native architecture**.

This project provisions:
- A custom VPC with public and private subnets
- An Amazon EKS cluster deployed in private subnets
- Managed EKS node groups
- Reusable Terraform modules for scalability and maintainability

---

## 🏗️ Architecture Overview

- **Region:** `eu-central-1`
- **Networking:** Custom VPC (`10.0.0.0/16`)
- **Availability Zones:** 3 AZs
- **Subnets:**
  - Public subnets (for load balancers / NAT)
  - Private subnets (for EKS worker nodes)
- **EKS Cluster:** Private control plane access
- **Node Groups:** Managed node groups with SSH access

---

## 📁 Project Structure

```text
terraform/
├── envs/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── prod/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── eks/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── README.md
```

## 🚀 Features

- Modular Terraform design  
- Environment-based deployments (`dev`, `prod`)  
- Private EKS cluster networking  
- AWS-managed node groups  
- Fully tagged AWS resources  
- Easily extendable (Ingress, Autoscaling, Monitoring)

---

## 🔧 Prerequisites

Ensure you have the following installed and configured:

- Terraform `>= 1.4`
- AWS CLI `>= 2.x`
- An AWS account
- An AWS IAM user or role with sufficient permissions
- An existing EC2 Key Pair (for SSH access to nodes)

---

## 🔐 AWS Authentication

Authentication is handled via environment variables or IAM roles.

Example using an AWS CLI profile:

```bash
export AWS_PROFILE=your-profile-name
export AWS_DEFAULT_REGION=eu-central-1
```

## 🛠️ Usage

### 1️⃣ Initialize Terraform

```bash
cd terraform/envs/dev
terraform init
```
### 2️⃣ Review the Execution Plan

```bash
terraform plan
```

### 3️⃣ Apply the Infrastructure

```bash
terraform apply
```

## 📤 Outputs

After a successful deployment, Terraform will output:
- EKS cluster name
- Cluster endpoint
- Cluster security group ID
- Node group information
These outputs can be used to configure kubectl.


## 🔗 Configure kubectl Access

### 1️⃣ Initialize Terraform

```bash
aws eks update-kubeconfig \
  --region eu-central-1 \
  --name eks-dev-cluster
```
### 2️⃣ Verify access

```bash
kubectl get nodes
```
---
## 🧪 Cleanup

### To destroy the infrastructure:

```bash
terraform destroy
```

