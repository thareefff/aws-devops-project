terraform {
  backend "s3" {
    bucket       = "aws-devops-lab-453090113233-ap-southeast-1"
    key          = "terraform/state/terraform.tfstate"
    region       = "ap-southeast-1"
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1"
}
