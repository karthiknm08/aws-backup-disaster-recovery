# Disaster Recovery Environment
# Existing AWS resources are referenced through variables.
# No infrastructure is created or modified.

locals {
  environment = "Disaster-Recovery"

  dr_resources = {
    vpc_id      = var.dr_vpc_id
    subnet_id   = var.dr_subnet_id
    instance_id = var.dr_instance_id
  }
}
