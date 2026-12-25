#################################
# Security Group
#################################

resource "aws_security_group" "allow_http" {
  vpc_id = var.vpc_id

  tags = {
    Name = "security_gp"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

#################################
# EC2 Instance
#################################

resource "aws_instance" "web" {
 ami                    = var.instance_ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.allow_http.id]
  tags = {
    Name = "website"
  }
}
