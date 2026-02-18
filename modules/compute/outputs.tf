output "bastion_public_ip" {
  description = "Bastion instance public IP"
  value       = aws_instance.bastion.public_ip
}

output "private_instance_id" {
  description = "Private instance ID"
  value       = aws_instance.private.id
}