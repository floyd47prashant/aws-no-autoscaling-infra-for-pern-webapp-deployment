
#aws_region, project, env are called input variables for 

variable "aws_region" {
    type = string
    description = "AWS region for this environment"
}

variable "project" {
    type = string
    description = "My-First-AWS-Terraform-IaC-Project"
}

variable "env" {
    type        = string
    description = "Environment name (dev/staging/prod)."
    validation {
        condition     = contains(["dev", "staging", "prod"], var.env)
        error_message = "env must be one of: dev, staging, prod."
    }
}