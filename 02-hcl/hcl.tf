terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.37.0"
    }
  }
}

resource "aws_s3_bucket" "my-bucket" {
  bucket = var.bucket-name
}

data "aws_s3_bucket" "my-external-bucket" {
  bucket = "not-managed-by-us"
}

variable "bucket-name" {
  type        = string
  description = "My varaible used to set bucket name"
  default     = "my_default_bucket_name"
}

output "bucket_id" {
  value = aws_s3_bucket.my-bucket.id
}


