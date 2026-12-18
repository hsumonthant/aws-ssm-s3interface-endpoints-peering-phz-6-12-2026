
packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "~> 1.8"
    }
  }
}

# ==========================================
# Singapore AMI Source
# ==========================================

source "amazon-ebs" "singapore" {
  region        = var.aws_region_singapore
  instance_type = var.instance_type
  ssh_username  = "ubuntu"

  ami_name = "hmt-singapore-fake-service-${formatdate("YYYYMMDD-hhmmss", timestamp())}"

  source_ami_filter {
    filters = {
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }

    owners      = ["099720109477"]
    most_recent = true
  }

  tags = {
    Name      = "hmt-singapore-fake-service"
    Region    = "Singapore"
    ManagedBy = "Packer"
    Owner     = var.owner
  }
}

# ==========================================
# Tokyo AMI Source
# ==========================================

source "amazon-ebs" "tokyo" {
  region        = var.aws_region_tokyo
  instance_type = var.instance_type
  ssh_username  = "ubuntu"

  ami_name = "hmt-tokyo-fake-service-${formatdate("YYYYMMDD-hhmmss", timestamp())}"

  source_ami_filter {
    filters = {
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }

    owners      = ["099720109477"]
    most_recent = true
  }

  tags = {
    Name      = "hmt-tokyo-fake-service"
    Region    = "Tokyo"
    ManagedBy = "Packer"
    Owner     = var.owner
  }
}

# ==========================================
# Ireland AMI Source
# ==========================================

source "amazon-ebs" "ireland" {
  region        = var.aws_region_ireland
  instance_type = var.instance_type
  ssh_username  = "ubuntu"

  ami_name = "hmt-ireland-fake-service-${formatdate("YYYYMMDD-hhmmss", timestamp())}"

  source_ami_filter {
    filters = {
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }

    owners      = ["099720109477"]
    most_recent = true
  }

  tags = {
    Name      = "hmt-ireland-fake-service"
    Region    = "Ireland"
    ManagedBy = "Packer"
    Owner     = var.owner
  }
}

# ==========================================
# Build Three Regional AMIs
# ==========================================

build {
  sources = [
    "source.amazon-ebs.singapore",
    "source.amazon-ebs.tokyo",
    "source.amazon-ebs.ireland"
  ]

  # ----------------------------------------
  # Install Docker on all three regions
  # ----------------------------------------

  provisioner "shell" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y docker.io",
      "sudo systemctl enable docker",
      "sudo systemctl start docker",
      "sudo docker pull ${var.docker_image}"
    ]
  }

  # ----------------------------------------
  # Install and Enable SSM Agent
  # ----------------------------------------

  provisioner "shell" {
    inline = [
      "sudo snap install amazon-ssm-agent --classic",
      "sudo systemctl enable snap.amazon-ssm-agent.amazon-ssm-agent.service",
      "sudo systemctl start snap.amazon-ssm-agent.amazon-ssm-agent.service"
    ]
  }

  # ----------------------------------------
  # Singapore Fake Service - Port 6666
  # ----------------------------------------

  provisioner "shell" {
    only = ["amazon-ebs.singapore"]

    inline = [
      "sudo docker run -d --restart unless-stopped --name singapore-service -p 6666:8080 -e NAME=singapore ${var.docker_image}"
    ]
  }

  # ----------------------------------------
  # Tokyo Fake Service - Port 7777
  # ----------------------------------------

  provisioner "shell" {
    only = ["amazon-ebs.tokyo"]

    inline = [
      "sudo docker run -d --restart unless-stopped --name tokyo-service -p 7777:8080 -e NAME=tokyo ${var.docker_image}"
    ]
  }

  # ----------------------------------------
  # Ireland Fake Service - Port 8888
  # ----------------------------------------

  provisioner "shell" {
    only = ["amazon-ebs.ireland"]

    inline = [
      "sudo docker run -d --restart unless-stopped --name ireland-service -p 8888:8080 -e NAME=ireland ${var.docker_image}"
    ]
  }
}
