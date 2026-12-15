terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 6.64.0"
    }
  }
}

provider "aws" {
  region = "eu-west-3"
}

resource "aws_instance" "dhruv_EC2" {
  ami           = var.ami
  instance_type = var.instance_type
  tags = {
    Name = "HelloWorld"
    Team = "networks"
  }
}

