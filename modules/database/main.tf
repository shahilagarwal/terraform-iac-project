resource "aws_db_subnet_group" "db_subnet_group" {
  name = "${var.environment}-db-subnet-group"

  subnet_ids = [
    var.private_subnet_1,
    var.private_subnet_2
  ]

  tags = {
    Name = "${var.environment}-db-subnet-group"
  }
}

resource "aws_db_instance" "mysql" {
  identifier = "${var.environment}-mysql-db"

  allocated_storage = 20
  engine            = "mysql"
  engine_version    = "8.0"

  instance_class = "db.t3.micro"

  username = "admin"
  password = var.db_password

  publicly_accessible = false

  skip_final_snapshot = true

  db_subnet_group_name = aws_db_subnet_group.db_subnet_group.name

  vpc_security_group_ids = [
    var.rds_security_group_id
  ]

  multi_az = false

  storage_encrypted = true

  tags = {
    Name        = "${var.environment}-mysql-db"
    Environment = var.environment
    ManagedBy   = "Terraform"
    Project     = "Capgemini-IaC-Project"
  }
}