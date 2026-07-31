terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.57.1"
    }
  }

 backend "s3" {
 bucket = "varad-state-bucket"
 key = "terraform.tfstate"
 use_lockfile = "true"
 region = "eu-north-1"
 }
}
