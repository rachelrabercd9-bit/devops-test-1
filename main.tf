
provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "./modules/network"
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "eks" {
  source = "./modules/eks"
  vpc_id          = module.network.vpc_id
  private_subnets = module.network.private_subnet_ids
  cluster_name    = var.cluster_name
}

module "s3" {
  source = "./modules/s3"
  bucket_name = var.bucket_name
}
