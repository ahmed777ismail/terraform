variable "env" {
  type        = string
  default     = "staging"
  description = "defing env"

}

variable "instance_ami" {
  type        = string
  default     = "ami-0c02fb55956c7d316"
  description = "defing ami for ec2"
}

variable "instance_type" {
  type        = string
  default     = "t3.small"
  description = "defing type for ec2"
}

variable  "instance_name"  {
    type        = string
  default     = "website_instance"
  description = "instance name"
}
