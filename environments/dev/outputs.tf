output "selected_region" {
  description = "AWS region selected for this environment"
  value       = var.aws_region
}

output "environment_name" {
  description = "Current environment"
  value       = var.environment
}
output "vpc_id" {
  description = "Development VPC ID"
  value       = aws_vpc.dev_vpc.id
}

output "vpc_cidr" {
  description = "Development VPC CIDR"
  value       = aws_vpc.dev_vpc.cidr_block
}
output "public_subnet_id" {
  description = "Development Public Subnet id"
  value       = aws_subnet.public_subnet.id
}
output "web_security_group_id" {
  value = aws_security_group.web_sg.id
}
output "ubuntu_ami_id" {
  description = "Latest Ubuntu 24.04 AMI ID"
  value       = data.aws_ssm_parameter.ubuntu_ami.value
  sensitive   = true
}
output "aws_key_pair" {
  description = "key name"
  value       = aws_key_pair.dev_key_pair.key_name
}
output "nginx_server_public_ip" {
  description = "Public IP of the Nginx practice server"
  value       = aws_instance.web_server_userdata.public_ip
}
