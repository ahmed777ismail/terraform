##############    for static analysis   ###################
resource "aws_instance" "web_instance" {
  ami           = "ami-0532be01f26a3de55"
  instance_type = "t3.micro"
  tags = {
    Name = "test"
  }
}
resource "aws_instance" "web_instance2" {
  ami           = "ami-0532be01f26a3de55"
  instance_type = "t3.micro"
  tags = {
    Name = "website"
  }
}
########     for unit testing      ###########
variable "bucket_name" {
  default = "my-test-bucket-12345"
}

