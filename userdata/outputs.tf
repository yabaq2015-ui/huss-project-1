output "frontend_public_ips" {
  value = module.frontend.public_ips
}

output "backend_private_ips" {
  value = module.backend.private_ips
}

output "database_private_ip" {
  value = module.database.private_ip
}
