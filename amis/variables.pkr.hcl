variable "aws_region_singapore" {
  type    = string
  default = "ap-southeast-1"
}

variable "aws_region_tokyo" {
  type    = string
  default = "ap-northeast-1"
}

variable "aws_region_ireland" {
  type    = string
  default = "eu-west-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "owner" {
  type    = string
  default = "hmt"
}

variable "docker_image" {
  type    = string
  default = "nicholasjackson/fake-service:v0.23.1"
}