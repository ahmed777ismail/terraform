module "vpc" {
    source = "./modules/vpc"

  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  vpc_name            = "demo-vpc"
}

module "ec2" {
  source = "./modules/ec2"

ami = "ami-0c02fb55956c7d316"
instance_type = "t3.small"
instance_name = "website"  
subnet_id = "subnet-043954a7df5bd64af"
}