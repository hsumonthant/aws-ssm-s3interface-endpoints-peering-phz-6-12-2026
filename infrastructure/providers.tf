terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Singapore Provider
provider "aws" {
  alias   = "singapore"
  region  = "ap-southeast-1"
  profile = "husmonthant"
}

# Tokyo Provider
provider "aws" {
  alias   = "tokyo"
  region  = "ap-northeast-1"
  profile = "husmonthant"
}

# Ireland Provider
provider "aws" {
  alias   = "ireland"
  region  = "eu-west-1"
  profile = "husmonthant"
}