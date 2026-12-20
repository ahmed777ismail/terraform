variable "env" {
  type        = string
  default     = "prod"
  description = "defing env"

}

variable "instance_ami" {
  type        = string
  default     = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  description = "defing ami for ec2"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "defing type for ec2"
}

variable  "instance_name"  {
    type        = string
  default     = "website_instance"
  description = "instance name"
}
