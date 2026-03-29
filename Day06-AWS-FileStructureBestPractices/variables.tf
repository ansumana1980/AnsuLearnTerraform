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
