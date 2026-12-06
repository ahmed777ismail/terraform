

resource "aws_instance" "website" {
  ami           = "ami-0532be01f26a3de55"
  instance_type = "t3.micro"
  tags = {
    Name = "website"
  }
  vpc_security_group_ids = [aws_security_group.web_sg.id]


  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "Hello from Terraform!" > /var/www/html/index.html
              EOF

}

resource "aws_security_group" "web_sg" {
  description = "creating security group for website"
  name        = "website_sg"
  tags = {
    Name = "web_security"
  }
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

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
