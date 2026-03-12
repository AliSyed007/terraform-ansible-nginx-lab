output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.ubuntu.public_ip
}

output "instance_public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.ubuntu.public_dns
}

output "ssh_command" {
  description = "SSH command for the instance"
  value       = "ssh -i ../${var.private_key_filename} ubuntu@${aws_instance.ubuntu.public_ip}"
}

output "ansible_host_line" {
  description = "Host line to place in ansible inventory"
  value       = "web ansible_host=${aws_instance.ubuntu.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=../${var.private_key_filename}"
}
