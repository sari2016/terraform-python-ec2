terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "82s-aws-state"
    key            = "python-ec2"
    region         = "us-east-1"
    dynamodb_table = "82s-aws-state-locking"
  }
}

provider "aws" {
  region = "us-east-1"
}