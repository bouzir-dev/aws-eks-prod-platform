module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.28"

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnets

  enable_irsa = true

  eks_managed_node_groups = {
    dev_nodes = {
      instance_types = ["t3.small"]

      min_size     = 1
      max_size     = 1
      desired_size = 1

      key_name = var.key_name
      ami_type = "AL2023_x86_64_STANDARD"

    }
  }

  tags = var.tags
}
