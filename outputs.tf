output "instance_id" {
  description = "EC2 instance ID"
  value       = module.web_server.instance_id
}
output "public_ip" {
  description = "EC2 public IP"
  value       = module.web_server.public_ip
}
output "instance_public_dns" {
  description = "EC2 public DNS"
  value       = module.web_server.instance_public_dns
}
