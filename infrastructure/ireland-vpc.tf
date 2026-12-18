# ==========================================
# Ireland Hub VPC
# ==========================================

resource "aws_vpc" "ireland_hub" {
  provider   = aws.ireland
  cidr_block = var.ireland_hub_cidr

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-ireland-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub"
    Region      = var.ireland_region
  }
}

resource "aws_subnet" "ireland_hub_private" {
  provider          = aws.ireland
  vpc_id            = aws_vpc.ireland_hub.id
  cidr_block        = "10.99.1.0/24"
  availability_zone = "${var.ireland_region}a"

  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-ireland-hub-private"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub-Private-Subnet"
    Region      = var.ireland_region
  }
}

resource "aws_route_table" "ireland_hub" {
  provider = aws.ireland
  vpc_id   = aws_vpc.ireland_hub.id

  tags = {
    Name        = "${var.project_name}-ireland-hub-rt"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Hub-Route-Table"
    Region      = var.ireland_region
  }
}

resource "aws_route_table_association" "ireland_hub_private" {
  provider       = aws.ireland
  subnet_id      = aws_subnet.ireland_hub_private.id
  route_table_id = aws_route_table.ireland_hub.id
}


# ==========================================
# Ireland Spoke VPC
# ==========================================

resource "aws_vpc" "ireland_spoke" {
  provider   = aws.ireland
  cidr_block = var.ireland_spoke_cidr

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-ireland-spoke"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke"
    Region      = var.ireland_region
  }
}

resource "aws_subnet" "ireland_spoke_private" {
  provider          = aws.ireland
  vpc_id            = aws_vpc.ireland_spoke.id
  cidr_block        = "10.99.17.0/24"
  availability_zone = "${var.ireland_region}a"

  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-ireland-spoke-private"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke-Private-Subnet"
    Region      = var.ireland_region
  }
}

resource "aws_route_table" "ireland_spoke" {
  provider = aws.ireland
  vpc_id   = aws_vpc.ireland_spoke.id

  tags = {
    Name        = "${var.project_name}-ireland-spoke-rt"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Role        = "Spoke-Route-Table"
    Region      = var.ireland_region
  }
}

resource "aws_route_table_association" "ireland_spoke_private" {
  provider       = aws.ireland
  subnet_id      = aws_subnet.ireland_spoke_private.id
  route_table_id = aws_route_table.ireland_spoke.id
}