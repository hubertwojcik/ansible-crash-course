terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_key_pair" "ansible" {
  key_name   = var.key_name
  public_key = file("~/.ssh/ansible_crash_course_key.pub")
}

data "aws_ami" "ubuntu" {
    most_recent = true
    filter {
        name   = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-22.04-amd64-server-*"]
    }

    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }
}

resource "aws_instance" "server_01" {
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
    key_name = var.key_name
}
