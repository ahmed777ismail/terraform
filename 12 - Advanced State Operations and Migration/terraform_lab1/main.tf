resource "aws_instance" "web-1" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  tags = {
    Name = "website-1"
  }
}

resource "aws_instance" "web-2" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  tags = {
    Name = "website-2"
  }
}

resource "aws_instance" "web-3" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  tags = {
    Name = "website-3"
  }
}


resource "aws_instance" "web-4" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  tags = {
    Name = "website-4"
  }
}

resource "aws_instance" "imported" {
  ami = "ami-0c1fe732b5494dc14"
  instance_type = "t3.micro"
  
}

import {
 to = aws_instance.imported-2
 id = "i-0b54405b1902bc682"

}

resource "aws_instance" "imported-2" {
  ami = "ami-0c1fe732b5494dc14"
  instance_type = "t3.micro"
  
}