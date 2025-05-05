provider "aws" {
  region  = "us-east-1"
  profile = "root"
}

terraform {
  backend "s3" {
    bucket = "jenkins-ha-state"
    key    = "compute/terraform.tfstate"
    region = "us-east-1"
  }
}

data "terraform_remote_state" "jenkins" {
  backend = "s3"
  config = {
    bucket = "jenkins-ha-state"
    key    = "network/terraform.tfstate"
    region = "us-east-1"
  }
}

module "ec2_instance" {
  source               = "../modules/ec2"
  instance_name        = var.instance_name_agent
  ami_id               = var.ami_id_agent
  instance_type        = var.instance_type
  key_name             = var.key_name
  subnet_ids     = data.terraform_remote_state.jenkins.outputs.vpc_public_subnets
  instance_count = var.instance_count
  agent_sg_id = module.sg.agent-sg
}


module "sg" {
  source = "../modules/sg"
  vpc_id = data.terraform_remote_state.jenkins.outputs.vpc_id
}

module "asg" {
  source            = "../modules/asg"
  ami_id            = var.ami_id_controller
  instance_type     = var.instance_type
  key_name          = var.key_name
  asg_sg_id         = module.sg.instance_sg_id
  subnets           = data.terraform_remote_state.jenkins.outputs.vpc_public_subnets
  alb_targetgrp_arn = module.lb.alb_targetgrp_arn
  #efs_dns           = data.terraform_remote_state.jenkins.outputs.efs_dns
}

module "lb" {
  source      = "../modules/lb"
  subnets     = data.terraform_remote_state.jenkins.outputs.vpc_public_subnets
  environment = var.env
  vpc_id      = data.terraform_remote_state.jenkins.outputs.vpc_id
  alb_sg_id   = module.sg.alb_sg_id
}
