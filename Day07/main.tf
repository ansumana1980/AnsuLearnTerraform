# Create EC2 instance
resource "aws_instance" "example" {
  count = var.instance_count
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-6.1-x86_64"
  instance_type = var.allowed_vm_types[1] # using the first allowed VM type from the list
  subnet_id     = aws_subnetDay07-TypeContraints.example.id
  #region       =tolist(var.allowed_region)[0] # using the first allowed region from the list
  region        = var.config.region
  
  monitoring    = var.monitoring_enabled
  associate_public_ip_address = var.associate_public_ip

  tags = var.tags
    
}

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
  
  tags = var.tags
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = var.cidr_block[0] # using the first CIDR block from the list
  from_port         = var.ingress_values[0] # using the first port from the list
  ip_protocol       = var.ingress_values[1] # using the second value from the list
  to_port           = var.ingress_values[2] # using the third port from the list
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
