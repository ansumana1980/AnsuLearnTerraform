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