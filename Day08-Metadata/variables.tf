# Define variables for environment
variable "environment" {
    default = "dev"
    type = string
}

# Define a variable for region
variable "region" {
    default = "us-east-1"
    type = string
}

# Define a variable for instance count
variable "instance_count" {
    description = "Number of EC2 instances to create"
    type        = number
    default     = 1
}

# Define a variable for monitoring
variable "monitoring_enabled" {
    description = "Enable detailed monitoring for EC2 instances"
    type        = bool
    default     = true
  
}

# Define a variable for allowed VM types
variable "associate_public_ip" {
    description = "Associate public IP address with EC2 instances"
    type        = bool
    default     = true

}

# Define a variable for a security group name
resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
 

  tags = {
    Name = "allow_tls"
  }
}

# Define a variable for a list of CIDR blocks
variable "cidr_block" {
  description = "CIDR block for the security group"
  type        = list(string)
  default     = ["10.0.0.0/8", "192.168.0.0/16", "172.16.0.0/12"]

}

#
variable "allowed_vm_types" {
  description = "List of allowed VM types"
  type        = list(string)
  default     = ["t2.micro", "t3.micro", "t3a.micro"]
}

#
variable "allowed_region" {
  description = "List of allowed regions"
  type        = set(string)
  default  = ["us-east-1", "us-west-1", "eu-west-1", "eu-west-1"]
}

# 
variable "tags" {
  type = map(string)
    default = {
        Name        = "dev-Instance"
        Environment = "dev"
        created_by  = "Terraform"
    }

}

# Define a variable for a tuple type
variable "ingress_values" {
    type = tuple([ number, string, number])
    default = [443, "tcp", 443]
       
}

# Define a variable for an object type
variable "config" {
  type = object({
    region = string,
    monitoring = bool,
    instance_count = number
})
    default = {
        region = "us-east-1",
        monitoring = true,
        instance_count = 1
    }

}

# Define a list variable for bucket names
variable "bucket_names_list" {
  type = list(string)
  default = ["my-day08-bucket00", "my-day08-bucket01", "my-day08-bucket02"]
  description = "list of S3 bucket names to create"
}

# Define a set variable for bucket names
variable "bucket_names_set" {
  type = set(string)
  default = ["my-day08-bucket000", "my-day08-bucket001", "my-day08-bucket002"]
  description = "set of S3 bucket names to create"
}

# Define a map variable for bucket names
variable "bucket_names_map" {
  type = map(string)
  default = {
    bucket1 = "my-day08-bucket0000",
    bucket2 = "my-day08-bucket0001",
    bucket3 = "my-day08-bucket0002"
  }
  description = "map of S3 bucket names to create"
}