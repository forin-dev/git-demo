terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
module "web_server" {
  source = "./modules/web-server"
  ami_id = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  key_name      = var.key_name
  project_name  = var.project_name
}

