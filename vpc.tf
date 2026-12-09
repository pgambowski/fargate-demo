provider "aws" {
  region = var.region
}

locals {
  azs = ["${var.region}a", "${var.region}b"]
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "main_vpc"
  cidr = var.vpc_cidr
  azs  = local.azs

  public_subnets = [for index in range(length(local.azs)) : cidrsubnet(var.vpc_cidr, 8, index)]
  private_subnets = [
    for index in range(length(local.azs)) : cidrsubnet(var.vpc_cidr, 8, index + 100)
  ]

  public_subnet_names  = ["public_subnet", "public_subnet"]
  private_subnet_names = ["private_subnet", "private_subnet"]

  enable_dns_support   = true
  enable_dns_hostnames = true
  enable_nat_gateway   = true
  single_nat_gateway   = true

  igw_tags = {
    Name = "main_igw"
  }
}
