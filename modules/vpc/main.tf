terraform {
  required_providers {
    aws = {
        source ="hashicorp/aws"
        version = "~> 6.46.0"
    }
  }
}

provider "aws" {
    region = var.aws_region
}

#VPC with cidr block
resource "aws_vpc" "this" {
  cidr_block = var.cidr-block
  enable_dns_hostnames = true
  enable_dns_support = true
}

#encryption control - security practice
resource "aws_vpc_encryption_control" "name" {
  vpc_id = aws_vpc.this.id
  mode = "monitor" #valid values monitor or enforce
}

#internet gateway
resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
}

#private subnet
resource "aws_subnet" "private" {
  vpc_id = aws_vpc.this.id
  cidr_block = var.private-cidr-block
  availability_zone = var.availability-zone
}

#public subnet
resource "aws_subnet" "public" {
    vpc_id = aws_vpc.this.id
    cidr_block = var.public-cidr-block
    availability_zone = var.availability-zone
    map_public_ip_on_launch = true
}

#public route table
resource "aws_route_table" "this" {
  vpc_id = aws_vpc.this.id

  route {
    #outbound traffic, egress = Any traffic leaving the public subnet
    #that is headed to any Ip address, send it via the Internet gateway
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }
}

# Associate public subnet with public route table
resource "aws_route_table_association" "this" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.this.id
}