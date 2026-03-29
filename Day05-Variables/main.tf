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

# Define variables for environment
variable "environment" {
    default = "dev"
    type = string
}

variable "channel_name" {
    default = "terraformbucket-AR5479"
    type = string
}

variable "region" {
    default = "us-east-1"
    type = string
}

# Define local variables for resource names
locals {
  
  bucket_name = "${var.channel_name}-bucket-${var.environment}"
  vpc_name    = "${var.channel_name}-vpc-${var.environment}"
  instance_name = "${var.channel_name}-instance-${var.environment}"
}

# Create an S3 bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = local.bucket_name

  tags = {
    Name        = local.bucket_name
    Environment = var.environment
    
  }
}

# Create VPC with CIDR block
resource "aws_vpc" "sample" {
  cidr_block = "10.0.0.0/16"
  region = var.region


  tags = {
    Name        = local.vpc_name
    Environment = var.environment
  }

}

# Create EC2 instance
resource "aws_instance" "sample" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-6.1-x86_64"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.sample.id
  region        = var.region

    tags = {
        Name        = local.instance_name
        Environment = var.environment
    }
}

# Define Output variables
output "vpc_id" {
    value = aws_vpc.sample.id
}

output "ec2_id" {
    value = aws_instance.sample.id
}

output "s3_id" {
    value = aws_s3_bucket.my_bucket.id
  
}