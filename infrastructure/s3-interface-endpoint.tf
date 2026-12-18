# ==========================================
# Centralized Singapore S3 Interface Endpoint
# ==========================================

resource "aws_vpc_endpoint" "singapore_s3" {
  provider          = aws.singapore
  vpc_id            = aws_vpc.singapore_hub.id
  service_name      = "com.amazonaws.${var.singapore_region}.s3"
  vpc_endpoint_type = "Interface"

  subnet_ids = [
    aws_subnet.singapore_hub_private.id
  ]

  security_group_ids = [
    aws_security_group.singapore_s3_endpoint.id
  ]

  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-singapore-central-s3"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Central-S3-Interface-Endpoint"
    Region      = var.singapore_region
  }
}