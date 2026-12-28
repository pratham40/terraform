module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "${local.name}-vpc"
  cidr = local.vpc_cidr
  version = "5.21.0"

  azs             = local.az
  private_subnets = local.private_subnet_cidr
  public_subnets  = local.public_subnet_cidr
  intra_subnets = local.intra_subnets

  enable_nat_gateway = true
  enable_vpn_gateway = true

  tags = {
    Terraform = "true"
    Environment = local.env
  }
}
