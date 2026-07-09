
# for tags merge and consistency
locals {
  common_tags = {
    Project     = "Sports Paradise"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

resource "aws_vpc" "main_vpc" {
  cidr_block = var.cidr_block_for_network
  
  # means whether the ec2 instance runs on shared hardware or dedicated hardware
  # default = shared hardware, dedicated = entire physical server
  instance_tenancy = "default"

  tags = merge(local.common_tags, {
    Name = "VPC for sports paradise"
  })
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main_vpc.id 
  cidr_block = var.cidr_block_for_public_subnet

  tags = merge(local.common_tags, {
    Name = "Public subnet for the VPC"
  })
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main_vpc.id

  tags = merge(local.common_tags, {
    Name = "Main igw for connecting vpc to internet"
  })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main_vpc.id 

  # 0.0.0.0/0 route is standard concept, so hardcode it as it won't change
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = merge(local.common_tags, {
    Name = "Route table for the public subnet"
  })
}

resource "aws_route_table_association" "public_route_table_association" {
  subnet_id = aws_subnet.public.id
  route_table_id = aws_route_table.public.id

}