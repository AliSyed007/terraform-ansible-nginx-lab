variable "aws_region" {
  description = "AWS region for the lab"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project name prefix for resources"
  type        = string
  default     = "tf-ansible-nginx-lab"
}

variable "instance_type" {
  description = "EC2 instance type kept intentionally small for low-cost/free-tier style usage"
  type        = string
  default     = "t2.micro"
}

variable "allowed_ssh_cidr" {
  description = "Your public IP in CIDR format for SSH access, for example 203.0.113.10/32"
  type        = string
}

variable "public_key_filename" {
  description = "Name of local public key file to save"
  type        = string
  default     = "tf-ansible-nginx-lab-key.pub"
}

variable "private_key_filename" {
  description = "Name of local private key file to save"
  type        = string
  default     = "tf-ansible-nginx-lab-key.pem"
}
