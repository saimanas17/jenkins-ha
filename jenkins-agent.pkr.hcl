packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.6"
      source  = "github.com/hashicorp/amazon"
    }
     ansible = {
      version = ">= 1.0.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}


variable "ami_id" {
  type    = string
  default = "ami-04b4f1a9cf54c11d0"
}


variable "public_key_path" {
    type = string
    default = "/jenkins/id_rsa.pub"
}

variable "vpc_id"{
  type=string
  default = env("VPC_ID")
}

variable "subnet_id"{
  type=string
  default = env("PUBLIC_SUBNET")
}

locals {
  app_name = "jenkins-agent"
}

source "amazon-ebs" "jenkins" {
  ami_name      = "${local.app_name}"
  instance_type = "t2.micro"
  region        = "us-east-1"
  vpc_id = "${var.vpc_id}"
  subnet_id="${var.subnet_id}"
  source_ami    = "${var.ami_id}"
  ssh_username  = "ubuntu"
  # remove the instance profile
  iam_instance_profile = "jenkins-instance-profile"
  tags = {
    Env  = "dev"
    Name = "${local.app_name}"
  }
}

build {
  sources = ["source.amazon-ebs.jenkins"]

  provisioner "ansible" {
  playbook_file = "ansible/jenkins-agent.yaml"
  extra_arguments = [ "--extra-vars", "public_key_path=${var.public_key_path}",  "--scp-extra-args", "'-O'", "--ssh-extra-args", "-o IdentitiesOnly=yes -o HostKeyAlgorithms=+ssh-rsa -o PubkeyAcceptedAlgorithms=+ssh-rsa" ]
  } 
  
  post-processor "manifest" {
    output = "manifest.json"
    strip_path = true
  }
}
