output "alb_dns_name" {
  description = "Public DNS of the Application Load Balancer"
  value       = aws_lb.app.dns_name
}
output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}
output "rds_endpoint" {
  description = "RDS database endpoint (private)"
  value       = aws_db_instance.main.address
}
