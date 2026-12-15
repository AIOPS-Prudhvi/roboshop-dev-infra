terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.71.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

terraform {
  backend "s3" {
    bucket = "dev.prudhvi.store"
    key    = "roboshop-frontend_alb.tfstate"
    region = "us-east-1"
    encrypt = "true"
    use_lockfile = "true"
  }
}

