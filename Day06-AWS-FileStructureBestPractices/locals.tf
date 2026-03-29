# Define local variables for resource names
locals {
  
  bucket_name = "${var.channel_name}-bucket-${var.environment}"
  vpc_name    = "${var.channel_name}-vpc-${var.environment}"
  instance_name = "${var.channel_name}-instance-${var.environment}"
}
