# ==========================================
# Singapore Spoke EC2 Security Group
# ==========================================

resource "aws_security_group" "singapore_ec2" {
  provider    = aws.singapore
  name        = "${var.project_name}-singapore-ec2-sg"
  description = "Security group for Singapore Spoke EC2"
  vpc_id      = aws_vpc.singapore_spoke.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-singapore-ec2-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "Spoke-EC2"
    Region      = var.singapore_region
  }
}


# ==========================================
# Tokyo Spoke EC2 Security Group
# ==========================================

resource "aws_security_group" "tokyo_ec2" {
  provider    = aws.tokyo
  name        = "${var.project_name}-tokyo-ec2-sg"
  description = "Security group for Tokyo Spoke EC2"
  vpc_id      = aws_vpc.tokyo_spoke.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-tokyo-ec2-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "Spoke-EC2"
    Region      = var.tokyo_region
  }
}


# ==========================================
# Ireland Spoke EC2 Security Group
# ==========================================

resource "aws_security_group" "ireland_ec2" {
  provider    = aws.ireland
  name        = "${var.project_name}-ireland-ec2-sg"
  description = "Security group for Ireland Spoke EC2"
  vpc_id      = aws_vpc.ireland_spoke.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-ireland-ec2-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "Spoke-EC2"
    Region      = var.ireland_region
  }
}


# ==========================================
# Singapore Hub SSM Endpoint Security Group
# ==========================================

resource "aws_security_group" "singapore_ssm_endpoint" {
  provider    = aws.singapore
  name        = "${var.project_name}-singapore-ssm-endpoint-sg"
  description = "Allow HTTPS from Singapore Spoke to SSM endpoints"
  vpc_id      = aws_vpc.singapore_hub.id

  ingress {
    description = "HTTPS from Singapore Spoke"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.singapore_spoke_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-singapore-ssm-endpoint-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "SSM-Endpoint"
    Region      = var.singapore_region
  }
}


# ==========================================
# Tokyo Hub SSM Endpoint Security Group
# ==========================================

resource "aws_security_group" "tokyo_ssm_endpoint" {
  provider    = aws.tokyo
  name        = "${var.project_name}-tokyo-ssm-endpoint-sg"
  description = "Allow HTTPS from Tokyo Spoke to SSM endpoints"
  vpc_id      = aws_vpc.tokyo_hub.id

  ingress {
    description = "HTTPS from Tokyo Spoke"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.tokyo_spoke_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-tokyo-ssm-endpoint-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "SSM-Endpoint"
    Region      = var.tokyo_region
  }
}


# ==========================================
# Ireland Hub SSM Endpoint Security Group
# ==========================================

resource "aws_security_group" "ireland_ssm_endpoint" {
  provider    = aws.ireland
  name        = "${var.project_name}-ireland-ssm-endpoint-sg"
  description = "Allow HTTPS from Ireland Spoke to SSM endpoints"
  vpc_id      = aws_vpc.ireland_hub.id

  ingress {
    description = "HTTPS from Ireland Spoke"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.ireland_spoke_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-ireland-ssm-endpoint-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "SSM-Endpoint"
    Region      = var.ireland_region
  }
}


# ==========================================
# Central Singapore S3 Interface Endpoint SG
# ==========================================

resource "aws_security_group" "singapore_s3_endpoint" {
  provider    = aws.singapore
  name        = "${var.project_name}-singapore-s3-endpoint-sg"
  description = "Allow HTTPS from all Spoke VPCs to central S3 endpoint"
  vpc_id      = aws_vpc.singapore_hub.id

  ingress {
    description = "HTTPS from Singapore Spoke"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.singapore_spoke_cidr]
  }

  ingress {
    description = "HTTPS from Tokyo Spoke"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.tokyo_spoke_cidr]
  }

  ingress {
    description = "HTTPS from Ireland Spoke"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.ireland_spoke_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-singapore-s3-endpoint-sg"
    Environment = var.environment
    Owner       = var.owner
    Role        = "S3-Interface-Endpoint"
    Region      = var.singapore_region
  }
}