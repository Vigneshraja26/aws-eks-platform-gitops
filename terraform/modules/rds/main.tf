locals {
  db_identifier       = coalesce(var.identifier, "${var.project_name}-${var.environment}-rds")
  user_tag_keys_lower = toset([for key in keys(var.tags) : lower(key)])

  common_tags = merge(
    var.tags,
    contains(local.user_tag_keys_lower, "project") ? {} : { Project = var.project_name },
    contains(local.user_tag_keys_lower, "environment") ? {} : { Environment = var.environment },
    contains(local.user_tag_keys_lower, "managedby") ? {} : { ManagedBy = "terraform" }
  )
}

resource "aws_db_subnet_group" "this" {
  name       = "${local.db_identifier}-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = merge(local.common_tags, { Name = "${local.db_identifier}-subnet-group" })
}

resource "aws_security_group" "this" {
  name        = "${local.db_identifier}-sg"
  description = "RDS security group"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.db_identifier}-sg" })
}

resource "aws_vpc_security_group_ingress_rule" "from_allowed_sg" {
  for_each                     = { for idx, sg_id in var.rds_allowed_security_group_ids : tostring(idx) => sg_id }
  security_group_id            = aws_security_group.this.id
  referenced_security_group_id = each.value
  from_port                    = var.port
  to_port                      = var.port
  ip_protocol                  = "tcp"
  description                  = "Allow DB access from approved security groups"
}

resource "aws_db_instance" "this" {
  identifier                      = local.db_identifier
  db_subnet_group_name            = aws_db_subnet_group.this.name
  vpc_security_group_ids          = [aws_security_group.this.id]
  engine                          = var.engine
  engine_version                  = var.engine_version
  instance_class                  = var.instance_class
  allocated_storage               = var.allocated_storage
  max_allocated_storage           = var.max_allocated_storage
  storage_encrypted               = true
  db_name                         = var.db_name
  username                        = var.master_username
  manage_master_user_password     = var.manage_master_user_password ? true : null
  password                        = var.manage_master_user_password ? null : var.master_password
  port                            = var.port
  backup_retention_period         = var.backup_retention_period
  multi_az                        = var.multi_az
  publicly_accessible             = false
  deletion_protection             = var.deletion_protection
  skip_final_snapshot             = var.skip_final_snapshot
  auto_minor_version_upgrade      = true
  copy_tags_to_snapshot           = true
  performance_insights_enabled    = true
  enabled_cloudwatch_logs_exports = var.engine == "postgres" ? ["postgresql"] : []

  tags = local.common_tags
}

data "aws_secretsmanager_secret_version" "managed_master" {
  count = var.manage_master_user_password ? 1 : 0

  secret_id = aws_db_instance.this.master_user_secret[0].secret_arn
}

resource "aws_secretsmanager_secret" "db_credentials" {
  name = var.db_secret_name

  tags = merge(local.common_tags, { Name = var.db_secret_name })
}

resource "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = aws_secretsmanager_secret.db_credentials.id
  secret_string = var.manage_master_user_password ? jsonencode({
    host     = aws_db_instance.this.address
    port     = aws_db_instance.this.port
    username = jsondecode(data.aws_secretsmanager_secret_version.managed_master[0].secret_string)["username"]
    password = jsondecode(data.aws_secretsmanager_secret_version.managed_master[0].secret_string)["password"]
    dbname   = var.db_name
    }) : jsonencode({
    host     = aws_db_instance.this.address
    port     = aws_db_instance.this.port
    username = var.master_username
    password = var.master_password
    dbname   = var.db_name
  })
}
