provider "aws" {
  region  = "us-east-1"
  profile = "root"
}

terraform {
  backend "s3" {
    bucket = "jenkins-ha-state"
    key    = "network/terraform.tfstate"
    region = "us-east-1"
  }
}

module "vpc" {
  source               = "../modules/vpc"
  vpc_cidr             = var.vpc_cidr
  vpc_name             = var.vpc_name
  destination_cidr     = var.destination_cidr
  private_subnet_cidrs = var.private_subnet_cidrs
  public_subnet_cidrs  = var.public_subnet_cidrs
}


module "efs_module" {
  source     = "../modules/efs"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
}

module "jenkins_iam" {
  source                = "../modules/iam"
  instance_profile_name = var.instance_profile_name
  iam_policy_name       = var.iam_policy_name
  role_name             = var.role_name
}

