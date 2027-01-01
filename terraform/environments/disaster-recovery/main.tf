# Disaster Recovery Environment
# Existing AWS resources are referenced through variables.
# No infrastructure is created or modified.

data "aws_vpc" "dr" {
  id = var.dr_vpc_id
}

data "aws_subnet" "dr" {
  id = var.dr_subnet_id
}

data "aws_instance" "dr" {
  instance_id = var.dr_instance_id
}

locals {
  environment = "Disaster-Recovery"
}
