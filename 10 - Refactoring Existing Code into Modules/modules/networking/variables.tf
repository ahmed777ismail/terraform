variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
}
variable "vpc_cidr" { 
    type        = string
}
variable "subnet_cidr" { 
    type        = string
}
variable "availability_zone" {
    type        = string
}