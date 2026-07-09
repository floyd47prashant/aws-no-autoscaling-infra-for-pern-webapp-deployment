variable "deployment_region" {
    description = "Will be deployed in ap-south-1"
    type = string
    default = "ap-south-1"
}

variable "cidr_block_for_network" {
    description = "The main cidr block for the network : 10.0.0.0/16"
    type = string
    default = "10.0.0.0/16"
}

variable "cidr_block_for_public_subnet" {
    description = "The cidr block for the public subnet: 10.0.1.0/16"
    type = string
    default = "10.0.1.0/24"
}