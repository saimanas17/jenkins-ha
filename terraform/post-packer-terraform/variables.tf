variable "ami_id_agent" {
  description = "The AMI ID for the agent"
  default     = "ami-0445fd5e81ac583e8"
}

variable "instance_type" {
  description = "The type of the instance"
  default     = "t2.small"
}

variable "instance_name_agent" {
  description = "The type of the instance"
  default     = "Jenkins Agent"
}

variable "key_name" {
  description = "The SSH key pair name"
  default     = "root-key"
}

variable "instance_count" {
  description = "The number of instances"
  default     = 1
}

variable "ami_id_controller" {
  description = "The AMI ID for the controller"
  default     = "ami-0dcd6b43c9066c7c7"
}

variable "env" {
  description = "The environment"
  default     = "dev"
}
