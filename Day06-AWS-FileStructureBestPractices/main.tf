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

