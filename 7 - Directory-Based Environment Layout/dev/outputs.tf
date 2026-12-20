output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.example.id
}

output "instance_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.example.private_ip
}