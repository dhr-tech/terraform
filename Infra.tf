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
  ami           = "ami-0f57133a57fb0b7a3"
  instance_type = "t3.micro"
  tags = {
    Name = "HelloWorld"
    Team = "networks"
  }
}

