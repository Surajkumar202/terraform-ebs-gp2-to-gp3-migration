# Step 06 - Create an EC2 instance plus a separately managed EBS data volume.
# The data volume starts as GP2. Change data_volume_type to gp3 to practice
# an in-place EBS volume modification without changing the volume size.
#
# Security: no inbound security-group rules are configured. Session Manager
# is the intended access path; the instance role grants SSM core permissions.

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_security_group" "instance" {
  name        = "${var.name_prefix}-instance-sg"
  description = "No inbound rules; outbound access for SSM management."
  vpc_id      = var.vpc_id

  # No ingress block: SSH and all other inbound traffic are denied.

  egress {
    description = "Allow outbound HTTPS and OS update traffic."
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-instance-sg"
  })
}

resource "aws_iam_role" "ssm" {
  name = "${var.name_prefix}-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ssm" {
  name = "${var.name_prefix}-ec2-ssm-profile"
  role = aws_iam_role.ssm.name

  tags = var.tags
}

resource "aws_instance" "this" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.instance.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.ssm.name

  # Keep the root disk GP3; only the separately attached data volume is migrated.
  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  depends_on = [aws_iam_role_policy_attachment.ssm_core]

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-ec2"
    Role = "gp2-to-gp3-migration-lab"
  })
}

resource "aws_ebs_volume" "data" {
  availability_zone = var.availability_zone
  size              = var.data_volume_size
  type              = var.data_volume_type
  encrypted         = true

  # GP3 performance fields are only set when the requested type is GP3.
  iops       = var.data_volume_type == "gp3" ? var.data_volume_iops : null
  throughput = var.data_volume_type == "gp3" ? var.data_volume_throughput : null

  tags = merge(var.tags, {
    Name    = "${var.name_prefix}-data"
    Purpose = "gp2-to-gp3-migration"
  })
}

resource "aws_volume_attachment" "data" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.data.id
  instance_id = aws_instance.this.id
}
