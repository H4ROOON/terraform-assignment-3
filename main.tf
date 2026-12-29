terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

variable "db_password" {
  type      = string
  sensitive = true
}

resource "aws_instance" "web" {
  ami           = "ami-0edd0480cb423ddb7"
  instance_type = "t3.micro"

  tags = {
    Name = "assignment3-ec2"
  }
}

resource "aws_db_instance" "mysql" {
  identifier          = "assignment3-mysql"
  engine              = "mysql"
  engine_version      = "8.4"
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  db_name             = "assignmentdb"
  username            = "admin"
  password            = var.db_password
  publicly_accessible = false
  skip_final_snapshot = true
}

resource "aws_s3_bucket" "bucket" {
  bucket_prefix = "assignment3-"
}

output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "s3_bucket_name" {
  value = aws_s3_bucket.bucket.bucket
}