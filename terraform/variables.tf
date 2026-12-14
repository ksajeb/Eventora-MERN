# AWS Region
variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

# EC2 AMI ID
variable "ami_id" {
  type    = string
  default = "ami-02254f23edf01d2b6"
}

# EC2 Instance Type
variable "instance_type" {
  type    = string
  default = "t2.micro"
}

# EC2 Key Pair
variable "key_name" {
  type    = string
  default = "devops-key"
}

variable "ssh_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
