\# Terraform - AWS Backup and Disaster Recovery



\## Project Overview



This directory contains Terraform configurations for the AWS Backup and Disaster Recovery project.



The project uses two AWS regions:



\- Primary Region: us-east-1 (N. Virginia)

\- Disaster Recovery Region: us-east-2 (Ohio)



\## Directory Structure



```text

terraform/

├── README.md

└── environments/

&#x20;   ├── primary/

&#x20;   └── disaster-recovery/

```



\## Primary Environment



Location: `environments/primary/`



\- AWS provider configuration

\- Primary region variables

\- Project outputs



\## Disaster Recovery Environment



Location: `environments/disaster-recovery/`



\- AWS provider configuration

\- DR region variables

\- Existing DR VPC, subnet and EC2 identifiers

\- Project outputs



\## Validation



Run these commands separately inside each environment directory:



```bash

terraform fmt -check

terraform init

terraform validate

terraform plan

```



\## Safety



The current Terraform configurations do not provision or modify AWS infrastructure.



Existing AWS resources are referenced through variables. No `terraform apply` should be performed without reviewing a complete infrastructure plan and explicitly approving the changes.



\## Important



Terraform state files and sensitive credentials must not be committed to GitHub.



