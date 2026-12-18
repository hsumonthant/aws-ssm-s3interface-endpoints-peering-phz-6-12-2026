# ==========================================
# Singapore SSM Interface Endpoints
# ==========================================

resource "aws_vpc_endpoint" "singapore_ssm" {
  provider            = aws.singapore
  vpc_id              = aws_vpc.singapore_hub.id
  service_name        = "com.amazonaws.${var.singapore_region}.ssm"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.singapore_hub_private.id]
  security_group_ids  = [aws_security_group.singapore_ssm_endpoint.id]
  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-singapore-ssm"
    Environment = var.environment
    Owner       = var.owner
    Region      = var.singapore_region
  }
}

resource "aws_vpc_endpoint" "singapore_ssmmessages" {
  provider            = aws.singapore
  vpc_id              = aws_vpc.singapore_hub.id
  service_name        = "com.amazonaws.${var.singapore_region}.ssmmessages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.singapore_hub_private.id]
  security_group_ids  = [aws_security_group.singapore_ssm_endpoint.id]
  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-singapore-ssmmessages"
    Environment = var.environment
    Owner       = var.owner
    Region      = var.singapore_region
  }
}


# ==========================================
# Tokyo SSM Interface Endpoints
# ==========================================

resource "aws_vpc_endpoint" "tokyo_ssm" {
  provider            = aws.tokyo
  vpc_id              = aws_vpc.tokyo_hub.id
  service_name        = "com.amazonaws.${var.tokyo_region}.ssm"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.tokyo_hub_private.id]
  security_group_ids  = [aws_security_group.tokyo_ssm_endpoint.id]
  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-tokyo-ssm"
    Environment = var.environment
    Owner       = var.owner
    Region      = var.tokyo_region
  }
}

resource "aws_vpc_endpoint" "tokyo_ssmmessages" {
  provider            = aws.tokyo
  vpc_id              = aws_vpc.tokyo_hub.id
  service_name        = "com.amazonaws.${var.tokyo_region}.ssmmessages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.tokyo_hub_private.id]
  security_group_ids  = [aws_security_group.tokyo_ssm_endpoint.id]
  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-tokyo-ssmmessages"
    Environment = var.environment
    Owner       = var.owner
    Region      = var.tokyo_region
  }
}


# ==========================================
# Ireland SSM Interface Endpoints
# ==========================================

resource "aws_vpc_endpoint" "ireland_ssm" {
  provider            = aws.ireland
  vpc_id              = aws_vpc.ireland_hub.id
  service_name        = "com.amazonaws.${var.ireland_region}.ssm"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.ireland_hub_private.id]
  security_group_ids  = [aws_security_group.ireland_ssm_endpoint.id]
  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-ireland-ssm"
    Environment = var.environment
    Owner       = var.owner
    Region      = var.ireland_region
  }
}

resource "aws_vpc_endpoint" "ireland_ssmmessages" {
  provider            = aws.ireland
  vpc_id              = aws_vpc.ireland_hub.id
  service_name        = "com.amazonaws.${var.ireland_region}.ssmmessages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.ireland_hub_private.id]
  security_group_ids  = [aws_security_group.ireland_ssm_endpoint.id]
  private_dns_enabled = false

  tags = {
    Name        = "${var.project_name}-ireland-ssmmessages"
    Environment = var.environment
    Owner       = var.owner
    Region      = var.ireland_region
  }
}