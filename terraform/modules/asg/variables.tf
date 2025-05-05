variable "ami_id" {
  description = "The ID of the Amazon Machine Image (AMI) to use for the EC2 instances."
}

variable "instance_type" {
  description = "The type of EC2 instance to use for the ASG."
}

variable "key_name" {
  description = "The name of the EC2 key pair to use for the instances."
}

variable "subnets" {
  description = "A list of subnet IDs to use for the resources."
  type        = list(string)
}

variable "asg_sg_id" {
  description = "ASG Security grp"
}

variable "alb_targetgrp_arn" {
  description = "ALB Target Grp ARN"
}

