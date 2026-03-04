variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-west-2"
}

variable "project_name" {
  description = "Tag prefix / project name."
  type        = string
  default     = "tf-ops-box"
}

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR."
  type        = string
  default     = "10.20.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "allow_ssh" {
  description = "If true, opens inbound SSH (not recommended)."
  type        = bool
  default     = false
}

variable "ssh_cidr_allowlist" {
  description = "CIDR allowed to SSH (only used if allow_ssh=true)."
  type        = string
  default     = "0.0.0.0/0"
}