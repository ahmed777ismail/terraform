module "network" {
  source = "./modules/networking"
environment = "dev"
vpc_cidr = "10.0.0.0/16"
subnet_cidr=  "10.0.1.0/24"
availability_zone = "us-east-1a"

}

module "compute" {
  source = "./modules/compute"
instance_ami = "ami-0c02fb55956c7d316"
instance_type = "t3.micro"
subnet_id = module.network.subnet_id
vpc_id =module.network.vpc_id

}

module "storage" {
  source = "./modules/storage"
}