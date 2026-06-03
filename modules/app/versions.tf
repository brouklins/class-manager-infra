terraform {
  required_version = ">= 1.13.0"

  required_providers {
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.7"
    }

    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.95"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }
}

