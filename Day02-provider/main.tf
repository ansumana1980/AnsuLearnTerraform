terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.37"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# create vpc with cidr block 10.0.0.0/16
resource "aws_vpc" "main" { 
  cidr_block = "10.0.0.0/16"  
}


