resource "aws_db_subnet_group" "gp_private_sns" {
  name       = "gp_private_sns"
  subnet_ids = var.sn_ids

  tags = {
    Name = "RDS subnet group"
  }
}

resource "aws_db_instance" "wp_db" {
  allocated_storage      = var.allocated_storage
  db_name                = var.db_name
  engine                 = "mysql"
  engine_version         = "8.4"
  instance_class         = var.instance_class
  username               = var.db_user
  password               = var.db_pwd
  skip_final_snapshot    = true
  multi_az               = var.multi_az
  db_subnet_group_name   = aws_db_subnet_group.gp_private_sns.name
  vpc_security_group_ids = [var.sg_id]
}
