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

resource "aws_instance" "web-3-refactor" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  tags = {
    Name = "website-3"
  }
}


resource "aws_instance" "web-4-refactor" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  tags = {
    Name = "website-4"
  }
}

moved {
  to = aws_instance.web-3-refactor
  from = aws_instance.web-3
}