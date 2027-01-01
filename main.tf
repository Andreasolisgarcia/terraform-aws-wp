provider "aws" {
  region = "eu-west-3"
}

module "networking" {
  source = "./modules/networking"
}

module "ec2" {
  source = "./modules/ec2"
  sn_id  = module.networking.sn_web_id
  sg_id  = module.networking.sg_web_id
}

module "ebs" {
  source = "./modules/ebs"
  ec2_id = module.ec2.ec2_wp_id
  ec2_az = module.ec2.ec2_wp_az
}
