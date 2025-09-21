output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

output "subnet_ids" {
  value = [aws_subnet.db_subnet1.id, aws_subnet.db_subnet2.id]
}

output "rds_endpoint" {
  value = aws_db_instance.my_rds.endpoint
}

output "rds_sg_id" {
  value = aws_security_group.rds_sg.id
}
