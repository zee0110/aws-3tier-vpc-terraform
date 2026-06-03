variable "aws_region" {
  type        = string
  default     = "ap-southeast-2" # Sydney
  description = "AWS region"
}
variable "project_name" {
  type        = string
  default     = "ha-3tier"
  description = "Name prefix for resources"
}
variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}
variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type for the web tier"
}
variable "db_instance_class" {
  type        = string
  default     = "db.t3.micro"
  description = "RDS instance class"
}
variable "db_username" {
  type        = string
  default     = "appadmin"
  description = "RDS master username"
}
variable "db_password" {
  type        = string
  sensitive   = true
  description = "RDS master password (supply via TF_VAR_db_password; never commit a real value)"
  default     = "ChangeMe-UseSecretsManager"
}
