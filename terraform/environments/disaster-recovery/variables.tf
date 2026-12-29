variable "project_name" {
  description = "Name of the AWS disaster recovery project"
  type        = string
  default     = "aws-backup-dr"
}

variable "aws_region" {
  description = "Disaster recovery AWS region"
  type        = string
  default     = "us-east-2"
}

variable "dr_vpc_id" {
  description = "Existing disaster recovery VPC ID"
  type        = string
  default     = "vpc-02a4694b0139da96d"
}

variable "dr_subnet_id" {
  description = "Existing disaster recovery subnet ID"
  type        = string
  default     = "subnet-0c42bdce181052db8"
}

variable "dr_instance_id" {
  description = "Existing restored EC2 instance ID"
  type        = string
  default     = "i-0003d2ed41bef6788"
}
