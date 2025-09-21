# -------------------
# VPC
# -------------------
resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  tags = { Name = "tcw_vpc" }
}

# -------------------
# Subnets
# -------------------
resource "aws_subnet" "db_subnet1" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.subnet1_cidr
  availability_zone = "ap-south-1a"
  tags = { Name = "tcw_database1" }
}

resource "aws_subnet" "db_subnet2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.subnet2_cidr
  availability_zone = "ap-south-1b"
  tags = { Name = "tcw_database2" }
}

# -------------------
# Security Group
# -------------------
resource "aws_security_group" "rds_sg" {
  name   = "tcw_security_group"
  vpc_id = aws_vpc.my_vpc.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # for testing, restrict later
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "tcw_security_group" }
}

# -------------------
# DB Subnet Group
# -------------------
resource "aws_db_subnet_group" "rds_subnets" {
  name       = "tcw_rds_subnet_group"
  subnet_ids = [aws_subnet.db_subnet1.id, aws_subnet.db_subnet2.id]
  tags       = { Name = "tcw_rds_subnet_group" }
}

# -------------------
# RDS Instance
# -------------------
resource "aws_db_instance" "my_rds" {
  allocated_storage     = 20
  engine                = "mysql"
  engine_version        = "8.0"
  instance_class        = "db.t3.micro"
  username              = var.rds_username
  password              = var.rds_password
  db_subnet_group_name  = aws_db_subnet_group.rds_subnets.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  skip_final_snapshot   = true

tags = {
  Name                  = var.rds_db_name
  
}

}
