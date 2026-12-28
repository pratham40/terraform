locals {
  region="eu-west-1"
  name="terraform-eks"
  vpc_cidr="10.0.0.0/16"
  az=["eu-west-1a","eu-west-1b","eu-west-1c"]
  public_subnet_cidr=["10.0.101.0/24","10.0.102.0/24"]
  private_subnet_cidr=["10.0.1.0/24","10.0.2.0/24"]
  intra_subnets=["10.0.5.0/24","10.0.6.0/24"]
  env="dev"
}