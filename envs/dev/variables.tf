
#aws_region, project, env are called input variables for 

variable "deployment_aws_region" {
  type        = string
  description = "AWS region for this environment"
  default     = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "SportsParadise-Live-On-EC2"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "cidr_block_for_network" {
  type    = string
  default = "10.0.0.0/16"
}

variable "cidr_block_for_public_subnet" {
  type    = string
  default = "10.0.1.0/24"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "env" {
  type        = string
  description = "Environment name (dev/staging/prod)."
  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "env must be one of: dev, staging, prod."
  }
}