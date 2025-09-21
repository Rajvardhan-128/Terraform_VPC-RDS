variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet1_cidr" {
  description = "CIDR block for Subnet 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "subnet2_cidr" {
  description = "CIDR block for Subnet 2"
  type        = string
  default     = "10.0.2.0/24"
}

variable "rds_username" {
  description = "RDS DB username"
  type        = string
  default     = "admin"
}

variable "rds_password" {
  description = "RDS DB password"
  type        = string
  default     = "Password123!"
}

variable "rds_db_name" {
  description = "RDS database name"
  type        = string
  default     = "mydatabase"
}
