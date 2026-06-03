locals {
  aws_region  = get_env("AWS_REGION", "us-east-1")
  account_id  = get_aws_account_id()
  bucket_name = "class-manager-${local.account_id}-tfstate-prod"
  lock_table  = "class-manager-tf-locks-prod"
}

remote_state {
  backend = "s3"

  config = {
    bucket         = local.bucket_name
    key            = "infra/prod/terraform.tfstate"
    region         = local.aws_region
    encrypt        = true
    dynamodb_table = local.lock_table
  }

  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
}

terraform {
  source = "../../modules/app"
}

inputs = {
  aws_region  = local.aws_region
  environment = "prod"
}

