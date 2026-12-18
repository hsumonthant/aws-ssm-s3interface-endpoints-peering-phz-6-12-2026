# ==========================================
# EC2 IAM Role for Systems Manager
# ==========================================

resource "aws_iam_role" "ec2_ssm" {
  name = "${var.project_name}-${var.environment}-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-ec2-ssm-role"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}


# ==========================================
# Attach AWS Managed SSM Policy
# ==========================================

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


# ==========================================
# EC2 Instance Profile
# ==========================================

resource "aws_iam_instance_profile" "ec2_ssm" {
  name = "${var.project_name}-${var.environment}-ec2-ssm-profile"

  role = aws_iam_role.ec2_ssm.name

  tags = {
    Name        = "${var.project_name}-ec2-ssm-profile"
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}