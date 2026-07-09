terraform {
  #terraform cli version = 1.15.6 or higher
  required_version = ">= 1.15.6"

  #aws provider's version = 6.46.0 or higher
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.46.0"
    }
  }
}