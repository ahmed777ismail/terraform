terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.31.0"
    }
  }

   backend "s3" {
    bucket = "s3-storage-state-terraform"
    key    = "prod/state"
    dynamodb_table = "dynamo-state-lock"
    region = "us-east-1"
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}