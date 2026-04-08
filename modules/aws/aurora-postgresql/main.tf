# Aurora PostgreSQL Module — Organization Approved
# Encryption at rest, Multi-AZ, automated backups

resource "aws_rds_cluster" "main" {
  cluster_identifier     = var.cluster_identifier
  engine                = "aurora-postgresql"
  engine_version        = var.engine_version
  master_username       = var.master_username
  master_password       = var.master_password
  db_subnet_group_name  = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.aurora.id]

  storage_encrypted     = true  # MANDATORY
  kms_key_id           = aws_kms_key.aurora.arn
  deletion_protection   = var.deletion_protection
  backup_retention_period = var.backup_retention_days
  preferred_backup_window = "03:00-04:00"
  skip_final_snapshot   = false
  final_snapshot_identifier = "${var.cluster_identifier}-final"

  tags = merge(var.tags, { "Encryption" = "AES-256", "ManagedBy" = "Cobalt" })
}

resource "aws_rds_cluster_instance" "main" {
  count              = var.multi_az ? 2 : 1
  identifier         = "${var.cluster_identifier}-${count.index + 1}"
  cluster_identifier = aws_rds_cluster.main.id
  instance_class     = var.instance_class
  engine             = "aurora-postgresql"
  tags               = var.tags
}

resource "aws_db_subnet_group" "main" {
  name       = "${var.cluster_identifier}-subnet-group"
  subnet_ids = var.subnet_ids
  tags       = var.tags
}

resource "aws_security_group" "aurora" {
  name_prefix = "${var.cluster_identifier}-aurora-"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  tags = var.tags
}

resource "aws_kms_key" "aurora" {
  description             = "KMS key for Aurora encryption"
  deletion_window_in_days = 7
  enable_key_rotation     = true
  tags                    = var.tags
}
