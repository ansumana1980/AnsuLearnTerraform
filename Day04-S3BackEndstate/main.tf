terraform {
    backend "s3" {
        bucket = "mybucket-AR5479-terraform-state"
        key    = "dev/terraform.tfstate"
        region = "us-east-1" 
        encrypt = true
        use_lockfile = true      
    }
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

# Create an S3 bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = "terraformbucket-AR5479" 

  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
    
  }
}

