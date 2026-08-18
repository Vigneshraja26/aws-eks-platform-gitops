locals {
  bastion_name = "${var.project_name}-${var.environment}-bastion"

  common_tags = merge(
    var.tags,
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  )

  ssm_endpoint_services = {
    ssm        = "com.amazonaws.${data.aws_region.current.name}.ssm"
    ec2message = "com.amazonaws.${data.aws_region.current.name}.ec2messages"
    ssmmessage = "com.amazonaws.${data.aws_region.current.name}.ssmmessages"
  }
}

data "aws_region" "current" {}

resource "aws_iam_role" "bastion" {
  name = "${local.bastion_name}-role"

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

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.bastion.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy" "eks_describe" {
  name = "${local.bastion_name}-eks-describe"
  role = aws_iam_role.bastion.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "eks:DescribeCluster",
          "eks:DescribeClusterVersions",
          "iam:GetOpenIDConnectProvider",
          "cloudformation:ListStacks",
          "ecr:DescribeImages",
          "s3:*",
          "eks:ListClusters"
        ],
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "bastion" {
  name = "${local.bastion_name}-instance-profile"
  role = aws_iam_role.bastion.name

  tags = local.common_tags
}

resource "aws_security_group" "bastion" {
  name        = "${local.bastion_name}-sg"
  description = "Security group for private bastion host"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    self        = true
    description = "Allow private PostgreSQL traffic within the bastion security group"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.bastion_name}-sg" })
}

resource "aws_instance" "bastion" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  iam_instance_profile        = aws_iam_instance_profile.bastion.name
  vpc_security_group_ids      = [aws_security_group.bastion.id]
  associate_public_ip_address = false

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    encrypted   = true
    volume_size = 20
    volume_type = "gp3"
  }

  tags = merge(local.common_tags, { Name = local.bastion_name })
}

resource "aws_security_group" "ssm_endpoints" {
  count       = var.create_ssm_vpc_endpoints ? 1 : 0
  name        = "${local.bastion_name}-ssm-endpoints-sg"
  description = "Security group for SSM interface endpoints"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion.id]
    description     = "Allow bastion host to connect to interface endpoints"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.bastion_name}-ssm-endpoints-sg" })
}

resource "aws_vpc_endpoint" "ssm_interface" {
  for_each = var.create_ssm_vpc_endpoints ? local.ssm_endpoint_services : {}

  vpc_id              = var.vpc_id
  service_name        = each.value
  vpc_endpoint_type   = "Interface"
  subnet_ids          = var.private_subnet_ids
  security_group_ids  = [aws_security_group.ssm_endpoints[0].id]
  private_dns_enabled = true

  tags = merge(local.common_tags, { Name = "${local.bastion_name}-${each.key}-vpce" })
}
