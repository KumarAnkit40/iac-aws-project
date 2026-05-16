provider "aws" {

  region = var.aws_region
}

module "vpc" {

  source = "../../modules/vpc"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr

  availability_zone = var.availability_zone
}

module "sg" {

  source = "../../modules/security-group"

  vpc_id = module.vpc.vpc_id
}

module "ec2" {

  source = "../../modules/ec2"

  ami           = var.ami
  instance_type = var.instance_type

  subnet_id = module.vpc.public_subnet_id

  sg_id = module.sg.sg_id
}

module "s3" {

  source = "../../modules/s3"

  bucket_name = var.bucket_name
}

module "rds" {

  source = "../../modules/rds"

  private_subnet_id = module.vpc.private_subnet_id

  private_subnet2_id = module.vpc.private_subnet2_id

  db_username = var.db_username

  db_password = var.db_password
}
