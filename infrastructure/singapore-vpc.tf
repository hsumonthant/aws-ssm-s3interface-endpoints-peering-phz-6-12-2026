# ==========================================
# Singapore Hub VPC
# ==========================================

resource "aws_vpc" "singapore_hub" {
  provider = aws.singapore

  cidr_block           = var.singapore_hub_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-singapore-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub"
    Region      = var.singapore_region
  }
}

# ==========================================
# Singapore Hub Private Subnet
# ==========================================

resource "aws_subnet" "singapore_hub_private" {
  provider = aws.singapore

  vpc_id                  = aws_vpc.singapore_hub.id
  cidr_block              = "10.77.1.0/24"
  availability_zone       = "ap-southeast-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-singapore-hub-private"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub-Private-Subnet"
  }
}

# ==========================================
# Singapore Hub Route Table
# ==========================================

resource "aws_route_table" "singapore_hub" {
  provider = aws.singapore

  vpc_id = aws_vpc.singapore_hub.id

  tags = {
    Name        = "${var.project_name}-singapore-hub-rt"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

resource "aws_route_table_association" "singapore_hub_private" {
  provider = aws.singapore

  subnet_id      = aws_subnet.singapore_hub_private.id
  route_table_id = aws_route_table.singapore_hub.id
}


# ==========================================
# Singapore Spoke VPC
# ==========================================

resource "aws_vpc" "singapore_spoke" {
  provider = aws.singapore

  cidr_block           = var.singapore_spoke_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-singapore-spoke"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke"
    Region      = var.singapore_region
  }
}

# ==========================================
# Singapore Spoke Private Subnet
# ==========================================

resource "aws_subnet" "singapore_spoke_private" {
  provider = aws.singapore

  vpc_id                  = aws_vpc.singapore_spoke.id
  cidr_block              = "10.77.17.0/24"
  availability_zone       = "ap-southeast-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-singapore-spoke-private"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke-Private-Subnet"
  }
}

# ==========================================
# Singapore Spoke Route Table
# ==========================================

resource "aws_route_table" "singapore_spoke" {
  provider = aws.singapore

  vpc_id = aws_vpc.singapore_spoke.id

  tags = {
    Name        = "${var.project_name}-singapore-spoke-rt"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

resource "aws_route_table_association" "singapore_spoke_private" {
  provider = aws.singapore

  subnet_id      = aws_subnet.singapore_spoke_private.id
  route_table_id = aws_route_table.singapore_spoke.id
}