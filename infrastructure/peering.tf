
# ==========================================
# 1. Singapore Hub <-> Singapore Spoke
# ==========================================

resource "aws_vpc_peering_connection" "singapore_hub_spoke" {
  provider    = aws.singapore
  vpc_id      = aws_vpc.singapore_hub.id
  peer_vpc_id = aws_vpc.singapore_spoke.id
  auto_accept = true

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name        = "${var.project_name}-singapore-hub-spoke"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# ==========================================
# 2. Tokyo Hub <-> Tokyo Spoke
# ==========================================

resource "aws_vpc_peering_connection" "tokyo_hub_spoke" {
  provider    = aws.tokyo
  vpc_id      = aws_vpc.tokyo_hub.id
  peer_vpc_id = aws_vpc.tokyo_spoke.id
  auto_accept = true

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name        = "${var.project_name}-tokyo-hub-spoke"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# ==========================================
# 3. Ireland Hub <-> Ireland Spoke
# ==========================================

resource "aws_vpc_peering_connection" "ireland_hub_spoke" {
  provider    = aws.ireland
  vpc_id      = aws_vpc.ireland_hub.id
  peer_vpc_id = aws_vpc.ireland_spoke.id
  auto_accept = true

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name        = "${var.project_name}-ireland-hub-spoke"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# ==========================================
# 4. Tokyo Spoke -> Singapore Hub
# Cross-Region Peering Requester
# ==========================================

resource "aws_vpc_peering_connection" "tokyo_spoke_singapore_hub" {
  provider    = aws.tokyo
  vpc_id      = aws_vpc.tokyo_spoke.id
  peer_vpc_id = aws_vpc.singapore_hub.id
  peer_region = var.singapore_region
  auto_accept = false

  tags = {
    Name        = "${var.project_name}-tokyo-spoke-singapore-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# Cross-Region Peering Accepter in Singapore

resource "aws_vpc_peering_connection_accepter" "tokyo_spoke_singapore_hub" {
  provider                  = aws.singapore
  vpc_peering_connection_id = aws_vpc_peering_connection.tokyo_spoke_singapore_hub.id
  auto_accept               = true

  tags = {
    Name        = "${var.project_name}-tokyo-spoke-singapore-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# ==========================================
# 5. Ireland Spoke -> Singapore Hub
# Cross-Region Peering Requester
# ==========================================

resource "aws_vpc_peering_connection" "ireland_spoke_singapore_hub" {
  provider    = aws.ireland
  vpc_id      = aws_vpc.ireland_spoke.id
  peer_vpc_id = aws_vpc.singapore_hub.id
  peer_region = var.singapore_region
  auto_accept = false

  tags = {
    Name        = "${var.project_name}-ireland-spoke-singapore-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# Cross-Region Peering Accepter in Singapore

resource "aws_vpc_peering_connection_accepter" "ireland_spoke_singapore_hub" {
  provider                  = aws.singapore
  vpc_peering_connection_id = aws_vpc_peering_connection.ireland_spoke_singapore_hub.id
  auto_accept               = true

  tags = {
    Name        = "${var.project_name}-ireland-spoke-singapore-hub"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}
