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
  value       = var.dr_vpc_id
}

output "dr_subnet_id" {
  description = "Existing disaster recovery subnet ID"
  value       = var.dr_subnet_id
}

output "dr_instance_id" {
  description = "Existing restored EC2 instance ID"
  value       = var.dr_instance_id
}
