module "vpc" {
  source               = "../../modules/vpc"
  vpc_cidr             = "10.10.0.0/16"
  vpc_name             = "novagems-dev-vpc"
  public_subnet_cidr   = "10.10.1.0/24"
  availability_zone    = "ap-south-1a"
}

module "security_group" {
  source = "../../modules/security-group"

  vpc_id             = module.vpc.vpc_id
  sg_name            = "novagems-dev-sg"
  allowed_ssh_cidr   = "0.0.0.0/0"
  allowed_http_cidr  = "0.0.0.0/0"
}

module "ec2" {
  source = "../../modules/ec2"

  subnet_id          = module.vpc.public_subnet_id
  security_group_id  = module.security_group.security_group_id
  instance_type      = "t2.micro"
  instance_name      = "novagems-dev-ec2"
  ami_id             = "ami-0a7cf821b91bcccbc"
}
