# ==========================================
# EC2 Instance IDs
# ==========================================

output "singapore_instance_id" {
  description = "Singapore private EC2 instance ID"
  value       = aws_instance.singapore.id
}

output "tokyo_instance_id" {
  description = "Tokyo private EC2 instance ID"
  value       = aws_instance.tokyo.id
}

output "ireland_instance_id" {
  description = "Ireland private EC2 instance ID"
  value       = aws_instance.ireland.id
}


# ==========================================
# EC2 Private IP Addresses
# ==========================================

output "singapore_private_ip" {
  description = "Singapore EC2 private IP"
  value       = aws_instance.singapore.private_ip
}

output "tokyo_private_ip" {
  description = "Tokyo EC2 private IP"
  value       = aws_instance.tokyo.private_ip
}

output "ireland_private_ip" {
  description = "Ireland EC2 private IP"
  value       = aws_instance.ireland.private_ip
}


# ==========================================
# VPC IDs
# ==========================================

output "singapore_hub_vpc_id" {
  description = "Singapore Hub VPC ID"
  value       = aws_vpc.singapore_hub.id
}

output "singapore_spoke_vpc_id" {
  description = "Singapore Spoke VPC ID"
  value       = aws_vpc.singapore_spoke.id
}

output "tokyo_hub_vpc_id" {
  description = "Tokyo Hub VPC ID"
  value       = aws_vpc.tokyo_hub.id
}

output "tokyo_spoke_vpc_id" {
  description = "Tokyo Spoke VPC ID"
  value       = aws_vpc.tokyo_spoke.id
}

output "ireland_hub_vpc_id" {
  description = "Ireland Hub VPC ID"
  value       = aws_vpc.ireland_hub.id
}

output "ireland_spoke_vpc_id" {
  description = "Ireland Spoke VPC ID"
  value       = aws_vpc.ireland_spoke.id
}


# ==========================================
# S3 Interface Endpoint
# ==========================================

output "singapore_s3_endpoint_id" {
  description = "Centralized Singapore S3 Interface Endpoint ID"
  value       = aws_vpc_endpoint.singapore_s3.id
}