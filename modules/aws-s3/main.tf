
terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "~> 6.46.0"
      }
    }
}

provider "aws" {
    region = var.aws_region
}

# s3 bucket creation
resource "aws_s3_bucket" "this"{
    bucket = var.the_bucket_name

    #tags are just key-value labels we attach to AWS resources.
    #Tags have no effect on how the resource works.
    tags = {
        Name = var.the_bucket_name
        Environment = var.environment
    }
}

# In management console = Block Public Access settings for this bucket
# this = just a local name 
# aws_s3_bucket_public_access_block = this is resource type that is in-built
# We cannot give our own name for the resource types

resource "aws_s3_bucket_public_access_block" "this" {
    bucket = aws_s3_bucket.this

    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
}

# In management console = Bucket Versioning
resource "aws_s3_bucket_versioning" "this" {
    bucket = aws_s3_bucket.this.id

    versioning_configuration {
      status = "Enabled"
    }
}

# In management console = Default encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
    bucket = aws_s3_bucket.this.id

    rule {
        apply_server_side_encryption_by_default {
          sse_algorithm = "AES-256"
        }
    }
}

# Resource-Based Policy (Bucket Policy)

