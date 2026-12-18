# ==========================================
# Singapore SSM Private Hosted Zones
# ==========================================

resource "aws_route53_zone" "singapore_ssm" {
  provider = aws.singapore
  name     = "ssm.${var.singapore_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.singapore_hub.id
  }
  lifecycle {
    ignore_changes = [vpc]
  }


  tags = {
    Name  = "${var.project_name}-singapore-ssm-phz"
    Owner = var.owner
  }
}

resource "aws_route53_record" "singapore_ssm" {
  provider = aws.singapore
  zone_id  = aws_route53_zone.singapore_ssm.zone_id
  name     = "ssm.${var.singapore_region}.amazonaws.com"
  type     = "A"

  alias {
    name                   = tolist(aws_vpc_endpoint.singapore_ssm.dns_entry)[0].dns_name
    zone_id                = tolist(aws_vpc_endpoint.singapore_ssm.dns_entry)[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_vpc_association_authorization" "singapore_ssm_spoke" {
  provider   = aws.singapore
  zone_id    = aws_route53_zone.singapore_ssm.zone_id
  vpc_id     = aws_vpc.singapore_spoke.id
  vpc_region = var.singapore_region
}

resource "aws_route53_zone_association" "singapore_ssm_spoke" {
  provider   = aws.singapore
  zone_id    = aws_route53_zone.singapore_ssm.zone_id
  vpc_id     = aws_vpc.singapore_spoke.id
  vpc_region = var.singapore_region

  depends_on = [
    aws_route53_vpc_association_authorization.singapore_ssm_spoke
  ]
}


resource "aws_route53_zone" "singapore_ssmmessages" {
  provider = aws.singapore
  name     = "ssmmessages.${var.singapore_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.singapore_hub.id
  }
  lifecycle {
    ignore_changes = [vpc]
  }


  tags = {
    Name  = "${var.project_name}-singapore-ssmmessages-phz"
    Owner = var.owner
  }
}

resource "aws_route53_record" "singapore_ssmmessages" {
  provider = aws.singapore
  zone_id  = aws_route53_zone.singapore_ssmmessages.zone_id
  name     = "ssmmessages.${var.singapore_region}.amazonaws.com"
  type     = "A"

  alias {
    name                   = tolist(aws_vpc_endpoint.singapore_ssmmessages.dns_entry)[0].dns_name
    zone_id                = tolist(aws_vpc_endpoint.singapore_ssmmessages.dns_entry)[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_vpc_association_authorization" "singapore_ssmmessages_spoke" {
  provider   = aws.singapore
  zone_id    = aws_route53_zone.singapore_ssmmessages.zone_id
  vpc_id     = aws_vpc.singapore_spoke.id
  vpc_region = var.singapore_region
}

resource "aws_route53_zone_association" "singapore_ssmmessages_spoke" {
  provider   = aws.singapore
  zone_id    = aws_route53_zone.singapore_ssmmessages.zone_id
  vpc_id     = aws_vpc.singapore_spoke.id
  vpc_region = var.singapore_region

  depends_on = [
    aws_route53_vpc_association_authorization.singapore_ssmmessages_spoke
  ]
}


# ==========================================
# Tokyo SSM Private Hosted Zones
# ==========================================

resource "aws_route53_zone" "tokyo_ssm" {
  provider = aws.tokyo
  name     = "ssm.${var.tokyo_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.tokyo_hub.id
  }
  lifecycle {
    ignore_changes = [vpc]
  }


  tags = {
    Name  = "${var.project_name}-tokyo-ssm-phz"
    Owner = var.owner
  }
}

resource "aws_route53_record" "tokyo_ssm" {
  provider = aws.tokyo
  zone_id  = aws_route53_zone.tokyo_ssm.zone_id
  name     = "ssm.${var.tokyo_region}.amazonaws.com"
  type     = "A"

  alias {
    name                   = tolist(aws_vpc_endpoint.tokyo_ssm.dns_entry)[0].dns_name
    zone_id                = tolist(aws_vpc_endpoint.tokyo_ssm.dns_entry)[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_vpc_association_authorization" "tokyo_ssm_spoke" {
  provider   = aws.tokyo
  zone_id    = aws_route53_zone.tokyo_ssm.zone_id
  vpc_id     = aws_vpc.tokyo_spoke.id
  vpc_region = var.tokyo_region
}

resource "aws_route53_zone_association" "tokyo_ssm_spoke" {
  provider   = aws.tokyo
  zone_id    = aws_route53_zone.tokyo_ssm.zone_id
  vpc_id     = aws_vpc.tokyo_spoke.id
  vpc_region = var.tokyo_region

  depends_on = [
    aws_route53_vpc_association_authorization.tokyo_ssm_spoke
  ]
}


resource "aws_route53_zone" "tokyo_ssmmessages" {
  provider = aws.tokyo
  name     = "ssmmessages.${var.tokyo_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.tokyo_hub.id
  }
  lifecycle {
    ignore_changes = [vpc]
  }


  tags = {
    Name  = "${var.project_name}-tokyo-ssmmessages-phz"
    Owner = var.owner
  }
}

resource "aws_route53_record" "tokyo_ssmmessages" {
  provider = aws.tokyo
  zone_id  = aws_route53_zone.tokyo_ssmmessages.zone_id
  name     = "ssmmessages.${var.tokyo_region}.amazonaws.com"
  type     = "A"

  alias {
    name                   = tolist(aws_vpc_endpoint.tokyo_ssmmessages.dns_entry)[0].dns_name
    zone_id                = tolist(aws_vpc_endpoint.tokyo_ssmmessages.dns_entry)[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_vpc_association_authorization" "tokyo_ssmmessages_spoke" {
  provider   = aws.tokyo
  zone_id    = aws_route53_zone.tokyo_ssmmessages.zone_id
  vpc_id     = aws_vpc.tokyo_spoke.id
  vpc_region = var.tokyo_region
}

resource "aws_route53_zone_association" "tokyo_ssmmessages_spoke" {
  provider   = aws.tokyo
  zone_id    = aws_route53_zone.tokyo_ssmmessages.zone_id
  vpc_id     = aws_vpc.tokyo_spoke.id
  vpc_region = var.tokyo_region

  depends_on = [
    aws_route53_vpc_association_authorization.tokyo_ssmmessages_spoke
  ]
}


# ==========================================
# Ireland SSM Private Hosted Zones
# ==========================================

resource "aws_route53_zone" "ireland_ssm" {
  provider = aws.ireland
  name     = "ssm.${var.ireland_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.ireland_hub.id
  }
  lifecycle {
    ignore_changes = [vpc]
  }


  tags = {
    Name  = "${var.project_name}-ireland-ssm-phz"
    Owner = var.owner
  }
}

resource "aws_route53_record" "ireland_ssm" {
  provider = aws.ireland
  zone_id  = aws_route53_zone.ireland_ssm.zone_id
  name     = "ssm.${var.ireland_region}.amazonaws.com"
  type     = "A"

  alias {
    name                   = tolist(aws_vpc_endpoint.ireland_ssm.dns_entry)[0].dns_name
    zone_id                = tolist(aws_vpc_endpoint.ireland_ssm.dns_entry)[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_vpc_association_authorization" "ireland_ssm_spoke" {
  provider   = aws.ireland
  zone_id    = aws_route53_zone.ireland_ssm.zone_id
  vpc_id     = aws_vpc.ireland_spoke.id
  vpc_region = var.ireland_region
}

resource "aws_route53_zone_association" "ireland_ssm_spoke" {
  provider   = aws.ireland
  zone_id    = aws_route53_zone.ireland_ssm.zone_id
  vpc_id     = aws_vpc.ireland_spoke.id
  vpc_region = var.ireland_region

  depends_on = [
    aws_route53_vpc_association_authorization.ireland_ssm_spoke
  ]
}


resource "aws_route53_zone" "ireland_ssmmessages" {
  provider = aws.ireland
  name     = "ssmmessages.${var.ireland_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.ireland_hub.id
  }
  lifecycle {
    ignore_changes = [vpc]
  }


  tags = {
    Name  = "${var.project_name}-ireland-ssmmessages-phz"
    Owner = var.owner
  }
}

resource "aws_route53_record" "ireland_ssmmessages" {
  provider = aws.ireland
  zone_id  = aws_route53_zone.ireland_ssmmessages.zone_id
  name     = "ssmmessages.${var.ireland_region}.amazonaws.com"
  type     = "A"

  alias {
    name                   = tolist(aws_vpc_endpoint.ireland_ssmmessages.dns_entry)[0].dns_name
    zone_id                = tolist(aws_vpc_endpoint.ireland_ssmmessages.dns_entry)[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_vpc_association_authorization" "ireland_ssmmessages_spoke" {
  provider   = aws.ireland
  zone_id    = aws_route53_zone.ireland_ssmmessages.zone_id
  vpc_id     = aws_vpc.ireland_spoke.id
  vpc_region = var.ireland_region
}

resource "aws_route53_zone_association" "ireland_ssmmessages_spoke" {
  provider   = aws.ireland
  zone_id    = aws_route53_zone.ireland_ssmmessages.zone_id
  vpc_id     = aws_vpc.ireland_spoke.id
  vpc_region = var.ireland_region

  depends_on = [
    aws_route53_vpc_association_authorization.ireland_ssmmessages_spoke
  ]
}

# ==========================================
# Centralized Singapore S3 Private Hosted Zone
# ==========================================

resource "aws_route53_zone" "singapore_s3" {
  provider = aws.singapore

  name = "s3.${var.singapore_region}.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.singapore_hub.id
  }

  vpc {
    vpc_id = aws_vpc.singapore_spoke.id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name  = "${var.project_name}-singapore-s3-phz"
    Owner = var.owner
  }
}

# S3 DNS Record 01
resource "aws_route53_record" "singapore_s3_record" {
  provider = aws.singapore

  zone_id = aws_route53_zone.singapore_s3.zone_id
  name    = "s3.${var.singapore_region}.amazonaws.com"
  type    = "A"

  alias {
    name = tolist(
      aws_vpc_endpoint.singapore_s3.dns_entry
    )[0].dns_name

    zone_id = tolist(
      aws_vpc_endpoint.singapore_s3.dns_entry
    )[0].hosted_zone_id

    evaluate_target_health = false
  }
}

# S3 DNS Record 02 - Wildcard
resource "aws_route53_record" "singapore_s3_wildcard" {
  provider = aws.singapore

  zone_id = aws_route53_zone.singapore_s3.zone_id
  name    = "*.s3.${var.singapore_region}.amazonaws.com"
  type    = "A"

  alias {
    name = tolist(
      aws_vpc_endpoint.singapore_s3.dns_entry
    )[0].dns_name

    zone_id = tolist(
      aws_vpc_endpoint.singapore_s3.dns_entry
    )[0].hosted_zone_id

    evaluate_target_health = false
  }
}

# ==========================================
# Tokyo Spoke - Cross Region PHZ Association
# ==========================================

resource "aws_route53_vpc_association_authorization" "singapore_s3_tokyo" {
  provider = aws.singapore

  zone_id    = aws_route53_zone.singapore_s3.zone_id
  vpc_id     = aws_vpc.tokyo_spoke.id
  vpc_region = var.tokyo_region
}

resource "aws_route53_zone_association" "singapore_s3_tokyo" {
  provider = aws.singapore

  zone_id    = aws_route53_zone.singapore_s3.zone_id
  vpc_id     = aws_vpc.tokyo_spoke.id
  vpc_region = var.tokyo_region

  depends_on = [
    aws_route53_vpc_association_authorization.singapore_s3_tokyo
  ]
}

# ==========================================
# Ireland Spoke - Cross Region PHZ Association
# ==========================================

resource "aws_route53_vpc_association_authorization" "singapore_s3_ireland" {
  provider = aws.singapore

  zone_id    = aws_route53_zone.singapore_s3.zone_id
  vpc_id     = aws_vpc.ireland_spoke.id
  vpc_region = var.ireland_region
}

resource "aws_route53_zone_association" "singapore_s3_ireland" {
  provider = aws.singapore

  zone_id    = aws_route53_zone.singapore_s3.zone_id
  vpc_id     = aws_vpc.ireland_spoke.id
  vpc_region = var.ireland_region

  depends_on = [
    aws_route53_vpc_association_authorization.singapore_s3_ireland
  ]
}