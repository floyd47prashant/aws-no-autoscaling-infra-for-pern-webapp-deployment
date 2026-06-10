variable "aws_region" {
  description = "deploying the infra in ap-south-1 region"
  type = string
  default = "ap-south-1"
}

variable "environment" {
  type = string
  default = "dev"
}

variable "cidr-block" {
  description = "The main default cidr block assigned to the company"
  type = string
  default = "10.0.0.0/16"
}

variable "private-cidr-block" {
  type = string
  default = "10.0.10.0/24"
}

variable "public-cidr-block" {
  type = string
  default = "10.0.20.0/24"
}

variable "availability-zone" {
  description = "Deploying on ap-south-1a AZ"
  type = string
  default = "ap-south-1a"
}