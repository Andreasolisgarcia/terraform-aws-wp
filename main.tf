provider "aws" {
  region = "eu-west-3"
}

module "networking" {
  source = "./modules/networking"
}
