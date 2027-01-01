# Terraform - AWS Backup and Disaster Recovery

## 1. Project Overview

This directory contains Terraform configurations for the AWS Backup and Disaster Recovery project.

The project uses two AWS regions:

- **Primary Region:** us-east-1 (N. Virginia)
- **Disaster Recovery Region:** us-east-2 (Ohio)

Terraform is currently used to define the environment configuration and reference existing disaster recovery infrastructure.

## 2. Directory Structure

```text
terraform/
├── README.md
└── environments/
    ├── primary/
    │   ├── providers.tf
    │   ├── variables.tf
    │   ├── main.tf
    │   ├── outputs.tf
    │   └── .terraform.lock.hcl
    └── disaster-recovery/
        ├── providers.tf
        ├── variables.tf
        ├── main.tf
        ├── outputs.tf
        └── .terraform.lock.hcl
```

## 3. Primary Environment

Location: `environments/primary/`

Contains:

- AWS provider configuration for us-east-1.
- Project and region variables.
- Project name and primary region outputs.

**Current status:** This environment is a Terraform scaffold. It does not yet contain AWS resource provisioning configurations.

## 4. Disaster Recovery Environment

Location: `environments/disaster-recovery/`

Contains:

- AWS provider configuration for us-east-2.
- DR region and existing resource ID variables.
- Read-only data sources referencing the existing DR VPC, subnet and EC2 instance.
- Outputs exposing infrastructure information.

**Current status:** The configuration successfully reads existing DR infrastructure without creating, modifying or deleting AWS resources.

## 5. Terraform Validation

Run these commands separately inside each environment directory:

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan
```

Review the Terraform plan before considering any infrastructure changes.

The current plans only propose saving output values to Terraform state.

## 6. Infrastructure Safety

- Existing AWS resources are not managed through Terraform resource blocks in the current configurations.
- The DR environment uses read-only data sources.
- The primary environment is currently a scaffold.
- Do not run `terraform apply` or `terraform destroy` as part of this project validation.
- Review and explicitly approve any future infrastructure changes.

## 7. Security

- Never commit AWS credentials or private keys.
- Do not commit Terraform state files.
- Keep sensitive variable files out of GitHub.
- Use appropriate IAM permissions for AWS access.

## 8. Future Improvements

- Add Terraform resource provisioning for the primary environment.
- Develop reusable Terraform modules.
- Expand DR infrastructure automation.
- Introduce remote Terraform state management with appropriate locking and access controls.

## 9. Conclusion

The current Terraform implementation provides environment configuration for both AWS regions and read-only references to existing disaster recovery infrastructure.

It establishes a foundation for future infrastructure-as-code automation.