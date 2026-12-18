
# ==========================================
# Singapore Private EC2
# ==========================================

resource "aws_instance" "singapore" {
  provider = aws.singapore

  ami           = "ami-027789ef1f297dec5"
  instance_type = var.instance_type

  subnet_id              = aws_subnet.singapore_spoke_private.id
  vpc_security_group_ids = [aws_security_group.singapore_ec2.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  depends_on = [
    aws_route53_zone_association.singapore_ssm_spoke,
    aws_route53_zone_association.singapore_ssmmessages_spoke,
    aws_route53_record.singapore_s3_record,
    aws_route53_record.singapore_s3_wildcard
  ]

  tags = {
    Name        = "${var.project_name}-singapore-ec2"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Region      = var.singapore_region
    Role        = "Spoke-Workload"
  }
}


# ==========================================
# Tokyo Private EC2
# ==========================================

resource "aws_instance" "tokyo" {
  provider = aws.tokyo

  ami           = "ami-0299a652c643fba6f"
  instance_type = var.instance_type

  subnet_id              = aws_subnet.tokyo_spoke_private.id
  vpc_security_group_ids = [aws_security_group.tokyo_ec2.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  depends_on = [
    aws_route53_zone_association.tokyo_ssm_spoke,
    aws_route53_zone_association.tokyo_ssmmessages_spoke,
    aws_route53_zone_association.singapore_s3_tokyo,
    aws_route53_record.singapore_s3_record,
    aws_route53_record.singapore_s3_wildcard
  ]

  tags = {
    Name        = "${var.project_name}-tokyo-ec2"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Region      = var.tokyo_region
    Role        = "Spoke-Workload"
  }
}


# ==========================================
# Ireland Private EC2
# ==========================================

resource "aws_instance" "ireland" {
  provider = aws.ireland

  ami           = "ami-0737786549cd6dbd8"
  instance_type = var.instance_type

  subnet_id              = aws_subnet.ireland_spoke_private.id
  vpc_security_group_ids = [aws_security_group.ireland_ec2.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  depends_on = [
    aws_route53_zone_association.ireland_ssm_spoke,
    aws_route53_zone_association.ireland_ssmmessages_spoke,
    aws_route53_zone_association.singapore_s3_ireland,
    aws_route53_record.singapore_s3_record,
    aws_route53_record.singapore_s3_wildcard
  ]

  tags = {
    Name        = "${var.project_name}-ireland-ec2"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Region      = var.ireland_region
    Role        = "Spoke-Workload"
  }
}
