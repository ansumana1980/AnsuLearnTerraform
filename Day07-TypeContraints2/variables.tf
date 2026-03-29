# Define variables for environment
variable "environment" {
    default = "dev"
    type = string
}

variable "region" {
    default = "us-east-1"
    type = string
}

variable "instance_count" {
    description = "Number of EC2 instances to create"
    type        = number
    default     = 1
}

variable "monitoring_enabled" {
    description = "Enable detailed monitoring for EC2 instances"
    type        = bool
    default     = true
  
}

variable "associate_public_ip" {
    description = "Associate public IP address with EC2 instances"
    type        = bool
    default     = true

}

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
 

  tags = {
    Name = "allow_tls"
  }
}

variable "cidr_block" {
  description = "CIDR block for the security group"
  type        = list(string)
  default     = ["10.0.0.0/8", "192.168.0.0/16", "172.16.0.0/12"]

}

variable "allowed_vm_types" {
  description = "List of allowed VM types"
  type        = list(string)
  default     = ["t2.micro", "t3.micro", "t3a.micro"]
}

variable "allowed_region" {
  description = "List of allowed regions"
  type        = set(string)
  default  = ["us-east-1", "us-west-1", "eu-west-1", "eu-west-1"]
}

variable "tags" {
  type = map(string)
    default = {
        Name        = "dev-Instance"
        Environment = "dev"
        created_by  = "Terraform"
    }

}

variable "ingress_values" {
    type = tuple([ number, string, number])
    default = [443, "tcp", 443]
       
}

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