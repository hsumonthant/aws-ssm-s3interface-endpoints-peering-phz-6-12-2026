# ==========================================
# Tokyo Hub VPC
# ==========================================

resource "aws_vpc" "tokyo_hub" {
  provider = aws.tokyo

  cidr_block           = var.tokyo_hub_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-tokyo-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub"
    Region      = var.tokyo_region
  }
}

# ==========================================
# Tokyo Hub Private Subnet
# ==========================================

resource "aws_subnet" "tokyo_hub_private" {
  provider = aws.tokyo

  vpc_id                  = aws_vpc.tokyo_hub.id
  cidr_block              = "10.88.1.0/24"
  availability_zone       = "ap-northeast-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-tokyo-hub-private"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub-Private-Subnet"
  }
}

# ==========================================
# Tokyo Hub Route Table
# ==========================================

resource "aws_route_table" "tokyo_hub" {
  provider = aws.tokyo

  vpc_id = aws_vpc.tokyo_hub.id

  tags = {
    Name        = "${var.project_name}-tokyo-hub-rt"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

resource "aws_route_table_association" "tokyo_hub_private" {
  provider = aws.tokyo

  subnet_id      = aws_subnet.tokyo_hub_private.id
  route_table_id = aws_route_table.tokyo_hub.id
}


# ==========================================
# Tokyo Spoke VPC
# ==========================================

resource "aws_vpc" "tokyo_spoke" {
  provider = aws.tokyo

  cidr_block           = var.tokyo_spoke_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-tokyo-spoke"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke"
    Region      = var.tokyo_region
  }
}

# ==========================================
# Tokyo Spoke Private Subnet
# ==========================================

resource "aws_subnet" "tokyo_spoke_private" {
  provider = aws.tokyo

  vpc_id                  = aws_vpc.tokyo_spoke.id
  cidr_block              = "10.88.17.0/24"
  availability_zone       = "ap-northeast-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-tokyo-spoke-private"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke-Private-Subnet"
  }
}

# ==========================================
# Tokyo Spoke Route Table
# ==========================================

resource "aws_route_table" "tokyo_spoke" {
  provider = aws.tokyo

  vpc_id = aws_vpc.tokyo_spoke.id

  tags = {
    Name        = "${var.project_name}-tokyo-spoke-rt"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

resource "aws_route_table_association" "tokyo_spoke_private" {
  provider = aws.tokyo

  subnet_id      = aws_subnet.tokyo_spoke_private.id
  route_table_id = aws_route_table.tokyo_spoke.id
}