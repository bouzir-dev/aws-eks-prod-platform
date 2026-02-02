provider "aws" {
  region = "eu-central-1"
}

module "vpc" {
  source = "../../modules/vpc"

  name = "eks-dev-vpc"
  cidr = "10.0.0.0/16"

  azs = [
    "eu-central-1a",
    "eu-central-1b",
    "eu-central-1c"
  ]

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24"
  ]

  private_subnets = [
    "10.0.101.0/24",
    "10.0.102.0/24",
    "10.0.103.0/24"
  ]

  tags = {
    Project     = "aws-eks-prod-platform"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

module "eks" {
  source          = "../../modules/eks"

  cluster_name    = "eks-dev-cluster"
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets

  key_name = "khalil-pem-ec1"  # replace with your SSH key in AWS

  tags = {
    Project     = "aws-eks-prod-platform"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}