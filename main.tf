provider "aws" {
  region = var.aws_region
  
}


terraform {
  required_version = ">= 0.15.3"
  backend "s3" {
    bucket = "ashfaq-terraform-state-bucket"
    key = "project1/terraform.tfstate"
    region = "us-east-2"
    dynamodb_table = "terraform-locks"
    
  }
}