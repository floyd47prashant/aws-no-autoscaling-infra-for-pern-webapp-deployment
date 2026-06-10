
variable "aws_region" {
  description = "The region where s3 bucket will be deployed in"
  type = string
  default = "ap-south-1"
}

variable "the_bucket_name" {
  description = "Naming bucket using account general namespace"
  type = string
}

#the default value will only be used by terraform if there's no value
#assigned for "environment" variable in terraform.tfvars file
#so simply it is for fallback purpose

variable "environment" {
  description = "This represents the environment tag for development"
  type = string
  default = "dev"
}

variable "app_role_arn" {
  description = "ARN of the IAM role allowed to rw objects"
  type = string
}