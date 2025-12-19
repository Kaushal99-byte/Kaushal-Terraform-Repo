terraform {
  cloud {
    organization = "kaushal-org"

    workspaces {
      name = "kaushal-ec2-nginx"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
