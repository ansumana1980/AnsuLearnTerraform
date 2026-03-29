Below are 10 powerful Terraform prompts you can paste as comments in your .tf file. These are designed to generate real-world, production-style infrastructure.

1. Full VPC Setup: # create a production-ready vpc with cidr 10.0.0.0/16, 2 public subnets, 2 private subnets, internet gateway, nat gateway, and route tables
2. EC2 + Security Group: # create an ec2 instance in a public subnet with a security group allowing ssh (22) and http (80) from anywhere, using latest amazon linux ami
3. Application Load Balancer: # create an application load balancer with target group and listener on port 80, attached to two public subnets
4. Auto Scaling Group: # create a launch template and auto scaling group with min 2 max 4 instances behind an application load balancer
5. S3 Secure Bucket (Production): # create a secure s3 bucket with versioning, encryption, block public access, and lifecycle policy for transition to glacier
6. RDS Database (Private): # create an rds mysql instance in private subnets with multi-az enabled and security group allowing access only from application servers
7. IAM Role for EC2: # create an iam role for ec2 with s3 read access and attach it using an instance profile
8. CloudWatch Monitoring: # create cloudwatch alarms for ec2 cpu utilization above 70 percent and send notification to sns topic
9. CloudFront + S3 Website: # create a cloudfront distribution with an s3 bucket as origin for static website hosting with https enabled
10. Full 3-Tier Architecture: # create a 3-tier architecture with vpc, public subnets for load balancer, private subnets for application servers, private database subnets for rds, including nat gateway and security groups


Stack prompts together
1. create a vpc with public and private subnets
2. create an application load balancer in public subnets
3. create ec2 instances in private subnets behind the load balancer
