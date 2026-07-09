
variable "instance_type" {
  description = "EC2 instance type for web app"
  type        = string
  default     = "t3.micro"
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_id" {
  type = string
}