
provider "aws" {
  region = var.deployment_aws_region

  default_tags {
    tags = {
      environment = var.environment
      project     = var.project_name
      managed_by  = "terraform"
    }
  }
}