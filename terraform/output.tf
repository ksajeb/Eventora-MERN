output "instance_id" {
  description = "ID of the Eventora EC2 instance"
  value       = aws_instance.eventora_ec2.id
}

output "application_url" {
  description = "Eventora frontend URL"
  value       = "http://${aws_instance.eventora_ec2.public_ip}:3000"
}

output "security_group_id" {
  description = "Security Group ID attached to Eventora EC2"
  value       = aws_security_group.eventora_sg.id
}
