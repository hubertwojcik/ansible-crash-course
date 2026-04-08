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

# Security group
resource "aws_security_group" "ansible_sg" {
  name        = "ansible_sg"
  description = "Allow access for ansible course"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}



# Compute
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "ansible_node" {
  count           = 3
  ami             = data.aws_ami.ubuntu.id
  instance_type   = "t3.micro"
  key_name        = var.key_name
  security_groups = [aws_security_group.ansible_sg.name]


  tags = {
    Name = count.index == 0 ? "ansible-master" : "ansible-worker-${count.index}"
    Role = count.index == 0 ? "master" : "worker"
  }
}
