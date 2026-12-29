variable "project_name" {
  description = "Name of the AWS disaster recovery project"
  type        = string
  default     = "aws-backup-dr"
}

variable "aws_region" {
  description = "Primary AWS region"
  type        = string
  default     = "us-east-1"
}
