output "private_ips" {
  value = aws_instance.postgres[*].private_ip
}
