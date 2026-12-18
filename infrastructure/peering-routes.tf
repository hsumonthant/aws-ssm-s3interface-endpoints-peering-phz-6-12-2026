# ==========================================
# Singapore Hub <-> Singapore Spoke
# ==========================================

resource "aws_route" "singapore_hub_to_spoke" {
  provider = aws.singapore

  route_table_id            = aws_route_table.singapore_hub.id
  destination_cidr_block    = var.singapore_spoke_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.singapore_hub_spoke.id
}

resource "aws_route" "singapore_spoke_to_hub" {
  provider = aws.singapore

  route_table_id            = aws_route_table.singapore_spoke.id
  destination_cidr_block    = var.singapore_hub_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.singapore_hub_spoke.id
}


# ==========================================
# Tokyo Hub <-> Tokyo Spoke
# ==========================================

resource "aws_route" "tokyo_hub_to_spoke" {
  provider = aws.tokyo

  route_table_id            = aws_route_table.tokyo_hub.id
  destination_cidr_block    = var.tokyo_spoke_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.tokyo_hub_spoke.id
}

resource "aws_route" "tokyo_spoke_to_hub" {
  provider = aws.tokyo

  route_table_id            = aws_route_table.tokyo_spoke.id
  destination_cidr_block    = var.tokyo_hub_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.tokyo_hub_spoke.id
}


# ==========================================
# Ireland Hub <-> Ireland Spoke
# ==========================================

resource "aws_route" "ireland_hub_to_spoke" {
  provider = aws.ireland

  route_table_id            = aws_route_table.ireland_hub.id
  destination_cidr_block    = var.ireland_spoke_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.ireland_hub_spoke.id
}

resource "aws_route" "ireland_spoke_to_hub" {
  provider = aws.ireland

  route_table_id            = aws_route_table.ireland_spoke.id
  destination_cidr_block    = var.ireland_hub_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.ireland_hub_spoke.id
}


# ==========================================
# Singapore Hub <-> Tokyo Spoke
# Cross-Region Peering
# ==========================================

resource "aws_route" "singapore_to_tokyo" {
  provider = aws.singapore

  route_table_id            = aws_route_table.singapore_hub.id
  destination_cidr_block    = var.tokyo_spoke_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.tokyo_spoke_singapore_hub.id

  depends_on = [
    aws_vpc_peering_connection_accepter.tokyo_spoke_singapore_hub
  ]
}

resource "aws_route" "tokyo_to_singapore" {
  provider = aws.tokyo

  route_table_id            = aws_route_table.tokyo_spoke.id
  destination_cidr_block    = var.singapore_hub_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.tokyo_spoke_singapore_hub.id

  depends_on = [
    aws_vpc_peering_connection_accepter.tokyo_spoke_singapore_hub
  ]
}


# ==========================================
# Singapore Hub <-> Ireland Spoke
# Cross-Region Peering
# ==========================================

resource "aws_route" "singapore_to_ireland" {
  provider = aws.singapore

  route_table_id            = aws_route_table.singapore_hub.id
  destination_cidr_block    = var.ireland_spoke_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.ireland_spoke_singapore_hub.id

  depends_on = [
    aws_vpc_peering_connection_accepter.ireland_spoke_singapore_hub
  ]
}

resource "aws_route" "ireland_to_singapore" {
  provider = aws.ireland

  route_table_id            = aws_route_table.ireland_spoke.id
  destination_cidr_block    = var.singapore_hub_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.ireland_spoke_singapore_hub.id

  depends_on = [
    aws_vpc_peering_connection_accepter.ireland_spoke_singapore_hub
  ]
}