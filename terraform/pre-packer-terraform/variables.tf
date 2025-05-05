variable "instance_profile_name" {
  description = "The name of the instance profile"
  type        = string
  default     = "jenkins-instance-profile"
}

variable "iam_policy_name" {
  description = "The name of the IAM policy"
  type        = string
  default     = "jenkins-iam-policy"
}

variable "role_name" {
  description = "The name of the IAM role"
  type        = string
  default     = "jenkins-role"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
  default     = "app-vpc"
}

variable "destination_cidr" {
  description = "The CIDR block for the destination route"
  type        = string
  default     = "0.0.0.0/0"
}

variable "private_subnet_cidrs" {
  description = "A list of CIDR blocks for the private subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "public_subnet_cidrs" {
  description = "A list of CIDR blocks for the public subnets"
  type        = list(string)
  default     = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
}
