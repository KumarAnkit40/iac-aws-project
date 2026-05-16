resource "aws_db_subnet_group" "db_subnet" {

  name = "project-db-subnet-group"

  subnet_ids = [
    var.private_subnet_id,
    var.private_subnet2_id
  ]

  tags = {
    Name = "DB subnet group"
  }
}

resource "aws_db_instance" "db" {

  allocated_storage = 20

  engine = "mysql"

  engine_version = "8.0"

  instance_class = "db.t3.micro"

  username = var.db_username

  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.db_subnet.name

  skip_final_snapshot = true

  publicly_accessible = false

  tags = {
    Name = "project-rds"
  }
}
