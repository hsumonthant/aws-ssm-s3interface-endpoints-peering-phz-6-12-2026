# ==========================================
# Project Configuration
# ==========================================

variable "project_name" {
  description = "Name prefix for all project resources"
  type        = string
  default     = "three-region-hub-spoke"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Resource owner tag"
  type        = string
  default     = "hmt"
}


# ==========================================
# AWS Regions
# ==========================================

variable "singapore_region" {
  description = "Singapore AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "tokyo_region" {
  description = "Tokyo AWS region"
  type        = string
  default     = "ap-northeast-1"
}

variable "ireland_region" {
  description = "Ireland AWS region"
  type        = string
  default     = "eu-west-1"
}


# ==========================================
# Singapore VPC CIDRs
# ==========================================

variable "singapore_hub_cidr" {
  description = "Singapore Hub VPC CIDR"
  type        = string
  default     = "10.77.0.0/20"
}

variable "singapore_spoke_cidr" {
  description = "Singapore Spoke VPC CIDR"
  type        = string
  default     = "10.77.16.0/20"
}


# ==========================================
# Tokyo VPC CIDRs
# ==========================================

variable "tokyo_hub_cidr" {
  description = "Tokyo Hub VPC CIDR"
  type        = string
  default     = "10.88.0.0/20"
}

variable "tokyo_spoke_cidr" {
  description = "Tokyo Spoke VPC CIDR"
  type        = string
  default     = "10.88.16.0/20"
}


# ==========================================
# Ireland VPC CIDRs
# ==========================================

variable "ireland_hub_cidr" {
  description = "Ireland Hub VPC CIDR"
  type        = string
  default     = "10.99.0.0/20"
}

variable "ireland_spoke_cidr" {
  description = "Ireland Spoke VPC CIDR"
  type        = string
  default     = "10.99.16.0/20"
}


# ==========================================
# EC2 Configuration
# ==========================================

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "root_volume_size" {
  description = "EC2 root volume size in GB"
  type        = number
  default     = 8
}