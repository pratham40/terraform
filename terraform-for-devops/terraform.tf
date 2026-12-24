terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  
  backend "s3" {
    bucket = "pratham-remote-bucket-17392"
    key    = "terraform.tfstate"
    region = "eu-west-1"
    dynamodb_table = "basic-dynamodb-table"
  }
}
