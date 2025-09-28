terraform {
    #required_version = ">= 1.0.0"

    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "my_server" {
    ami           = "ami-053b0d53c279acc94" # Amazon Linux 2 AMI
    instance_type = "t2.micro"

    tags = {
        Name = "MyServer"
    } 
}