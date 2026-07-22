variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for public subnets (2 subnets across 2 AZs)"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidr" {
  type        = string
  description = "CIDR block for the private subnet"
  default     = "10.0.3.0/24"
}

variable "ec2_instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "ec2_key_pair_name" {
  type        = string
  description = "Name of an existing EC2 key pair (optional)"
  default     = ""
}

variable "rds_instance_class" {
  type        = string
  description = "RDS instance class"
  default     = "db.t3.micro"
}

variable "rds_db_name" {
  type        = string
  description = "Name of the RDS database"
  default     = "mydb"
}

variable "rds_username" {
  type        = string
  description = "Username for the RDS database"
  default     = "admin"
}

variable "rds_password" {
  type        = string
  description = "Password for the RDS database (sensitive)"
  sensitive   = true
  default     = ""
}
