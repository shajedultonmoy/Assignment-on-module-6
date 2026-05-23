output "frontend_public_ip" {
  description = "Public IP address of the frontend EC2 instance."
  value       = aws_instance.frontend.public_ip
}

output "frontend_public_dns" {
  description = "Public DNS name for the frontend EC2 instance."
  value       = aws_instance.frontend.public_dns
}

output "backend_public_ip" {
  description = "Public IP address of the backend EC2 instance."
  value       = aws_instance.backend.public_ip
}

output "backend_public_dns" {
  description = "Public DNS name for the backend EC2 instance."
  value       = aws_instance.backend.public_dns
}

output "db_endpoint" {
  description = "RDS MySQL endpoint address."
  value       = aws_db_instance.mysql.address
}

output "db_port" {
  description = "RDS MySQL port."
  value       = aws_db_instance.mysql.port
}

output "db_password" {
  description = "Generated database password, only when not explicitly provided."
  value       = local.database_password
  sensitive   = true
}
