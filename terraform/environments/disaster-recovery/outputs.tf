output "project_name" {
  description = "Disaster recovery project name"
  value       = var.project_name
}

output "dr_region" {
  description = "Disaster recovery AWS region"
  value       = var.aws_region
}

output "dr_vpc_id" {
  description = "Existing disaster recovery VPC ID"
  value       = data.aws_vpc.dr.id
}

output "dr_vpc_cidr" {
  description = "Disaster recovery VPC CIDR block"
  value       = data.aws_vpc.dr.cidr_block
}

output "dr_subnet_id" {
  description = "Existing disaster recovery subnet ID"
  value       = data.aws_subnet.dr.id
}

output "dr_subnet_cidr" {
  description = "Disaster recovery subnet CIDR block"
  value       = data.aws_subnet.dr.cidr_block
}

output "dr_instance_id" {
  description = "Existing restored EC2 instance ID"
  value       = data.aws_instance.dr.id
}

output "dr_instance_type" {
  description = "Restored EC2 instance type"
  value       = data.aws_instance.dr.instance_type
}

output "dr_instance_private_ip" {
  description = "Restored EC2 private IP"
  value       = data.aws_instance.dr.private_ip
}

output "dr_instance_public_ip" {
  description = "Restored EC2 public IP"
  value       = data.aws_instance.dr.public_ip
}
