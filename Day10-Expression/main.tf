# Create EC2 instances with lifecycle rules
resource "aws_instance" "example" {
  region = var.region
  tags = var.tags

  lifecycle {
    create_before_destroy = true # Ensure new instance is created before the old one is destroyed during updates to prevent downtime
    prevent_destroy = false # Allow destruction of the instance when necessary (e.g., during scaling

  }
}

# Create AWS Launch Template and Auto Scaling Group 
resource "aws_launch_template" "app_server" {
  name_prefix   = "app-server-"
  image_id      = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI
  instance_type = var.allowed_vm_types[0] # Use the first allowed VM type from the list
  
    tag_specifications {
      resource_type = "instance"
      tags = var.tags
    }
  }

# Create an Auto Scaling Group 
resource "aws_autoscaling_group" "app_servers" {
  name                      = "app-servers-asg"
  max_size                  = 5
  min_size                  = 1
  desired_capacity          = 2
  health_check_type         = "EC2"
  availability_zones        = ["us-east-1a", "us-east-1b", "us-east-1c"]
  
  launch_template {
    id      = aws_launch_template.app_server.id
    version = "$Latest"
    
  }

  tag {
    key = "Name"
    value = "App Server ASG"
    propagate_at_launch = true
  }

  tag {
    key = "Demo"
    value = "ignore_changes"
    propagate_at_launch = false
  }

  # Add lifecycle rules to ignore changes to desired_capacity and load_balancers to prevent unnecessary updates to the ASG when these attributes are modified outside of Terraform 
  # (e.g., by auto-scaling policies or manual adjustments in the AWS console)
  lifecycle {
    ignore_changes = [
    desired_capacity,
    # Also Ignore load_balancers if added later by other resources or manually to avoid unnecessary updates to the ASG 
    ] 
  }

  
}