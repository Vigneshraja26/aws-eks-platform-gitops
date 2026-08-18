output "db_instance_identifier" {
  description = "Identifier of the RDS DB instance."
  value       = aws_db_instance.this.identifier
}

output "db_instance_endpoint" {
  description = "Connection endpoint for the RDS DB instance."
  value       = aws_db_instance.this.endpoint
}

output "db_instance_address" {
  description = "DNS address of the RDS DB instance."
  value       = aws_db_instance.this.address
}

output "db_instance_port" {
  description = "Port of the RDS DB instance."
  value       = aws_db_instance.this.port
}

output "db_security_group_id" {
  description = "Security group ID attached to the RDS DB instance."
  value       = aws_security_group.this.id
}

output "db_credentials_secret_name" {
  description = "Name of the Secrets Manager secret with DB credentials."
  value       = aws_secretsmanager_secret.db_credentials.name
}

output "db_credentials_secret_arn" {
  description = "ARN of the Secrets Manager secret with DB credentials."
  value       = aws_secretsmanager_secret.db_credentials.arn
}
