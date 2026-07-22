resource "aws_db_subnet_group" "main" {
  name       = "main-db-subnet-group"
  subnet_ids = [aws_subnet.private.id]

  tags = {
    Name = "main-db-subnet-group"
  }
}

resource "aws_db_instance" "main" {
  identifier             = "main-rds-instance"
  engine                 = "postgres"
  engine_version         = "15.6"
  instance_class         = var.rds_instance_class
  allocated_storage      = 20
  db_name                = var.rds_db_name
  username               = var.rds_username
  password               = var.rds_password != "" ? var.rds_password : "defaultpassword123"
  vpc_security_group_ids = [aws_security_group.rds.id]
  db_subnet_group_name   = aws_db_subnet_group.main.name
  publicly_accessible    = false
  skip_final_snapshot    = true

  tags = {
    Name = "main-rds-instance"
  }
}
