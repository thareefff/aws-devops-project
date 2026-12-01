output "ec2_public_ip" {
  description = "Public IP of Nginx server"
  value       = aws_instance.web_server.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS of Nginx server"
  value       = aws_instance.web_server.public_dns
}
