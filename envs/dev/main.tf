module "aws_vpc_networking" {
  source = "../../modules/aws-vpc"
  cidr_block_for_network = var.cidr_block_for_network
  cidr_block_for_public_subnet = var.cidr_block_for_public_subnet
}

module "aws_ec2_instance" {
  source = "../../modules/aws-ec2"

  #aws_vpc_networking is the name above of the module
  
  vpc_id = module.aws_vpc_networking.vpc_id
  public_subnet_id = module.aws_vpc_networking.public_subnet_id
  instance_type = var.instance_type
}