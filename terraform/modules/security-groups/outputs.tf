output "frontend_sg" {
  value = aws_security_group.frontend.id
}

output "backend_sg" {
  value = aws_security_group.backend.id
}

output "database_sg" {
  value = aws_security_group.database.id
}
