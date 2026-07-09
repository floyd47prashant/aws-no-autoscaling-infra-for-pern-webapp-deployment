deployment_region = "ap-south-1"
project_name      = "prod_pern"
environment       = "bootstrap"

#hyphenated as bucket name cannot allow underscore
state_bucket_name = "prod-pern-terraform-state-ap-south-1"
lock_table_name   = "prod_pern_terraform_locks"
