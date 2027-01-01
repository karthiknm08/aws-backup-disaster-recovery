# AWS Backup and Disaster Recovery – Setup Guide



## 1. Prerequisites



Before setting up the project, ensure the following are available:



- AWS account with appropriate IAM permissions.

- AWS CLI installed and configured.

- Terraform installed.

- Git installed.

- GitHub account.

- Basic knowledge of AWS EC2, EBS, S3, VPC, IAM and AWS Backup.



## 2. AWS CLI Configuration



Install and configure the AWS CLI.



Verify the installation:



```bash

aws --version

```



Configure AWS credentials:



```bash

aws configure

```



Enter the AWS access key, secret key, default region and output format when prompted.



Verify the active AWS identity:



```bash

aws sts get-caller-identity

```



Never commit AWS credentials or secret keys to GitHub.



## 3. Primary Region Setup



**Region:** us-east-1 (N. Virginia)



The primary environment contains:



- Amazon EC2 instance.

- Amazon EBS storage volume.

- AWS Backup vault.

- AWS Backup plan.

- AWS KMS encryption.

- Amazon SNS notification topic.



Configure an AWS Backup plan to protect the EC2/EBS resources.



The implemented backup schedule runs twice daily, with a seven-day retention period.



## 4. Cross-Region Backup Configuration



**Disaster Recovery Region:** us-east-2 (Ohio)



Configure the primary AWS Backup plan with a cross-region copy action targeting the DR backup vault.



Verify that backup recovery points are available in the secondary region.



Example verification command:



```bash

aws backup list-recovery-points-by-backup-vault \

  --region us-east-2 \

  --backup-vault-name DR-Backup-Vault \

  --output table

```



## 5. Disaster Recovery Infrastructure



The DR environment includes:



- Amazon VPC.

- Public subnet.

- Restored EC2 instance.

- Encrypted EBS volume.

- AWS KMS encryption.



The restored EC2 instance was launched in us-east-2 using an available cross-region recovery point.



Verify the instance:



```bash

aws ec2 describe-instances \

  --region us-east-2 \

  --instance-ids i-0003d2ed41bef6788 \

  --query 'Reservations[0].Instances[0].{State:State.Name,PublicIP:PublicIpAddress,PrivateIP:PrivateIpAddress}' \

  --output table

```



## 6. Amazon S3 Application Data Recovery



Application backup data is stored in Amazon S3.



Download the backup object for validation:



```bash

aws s3 cp \

  s3://karthik-dr-backup-unique-id/application-backup/app-data.txt \

  ./app-data-restored.txt

```



Verify the downloaded content:



```bash

cat app-data-restored.txt

```



The restored file should contain the expected application backup content.



Do not commit application data files containing sensitive information.



## 7. SNS Email Notifications



Amazon SNS is configured in the primary and DR regions.



The notification workflow uses AWS Backup vault events and SNS topics to deliver email notifications.



Verify the SNS topic:



```bash

aws sns list-topics --region us-east-2

```



Verify the subscription:



```bash

aws sns list-subscriptions-by-topic \

  --region us-east-2 \

  --topic-arn arn:aws:sns:us-east-2:456651118293:DR-Backup-Notifications

```



Direct SNS email delivery was successfully tested in the DR region.



Actual AWS Backup event-triggered email delivery in the DR region remains to be verified.



## 8. Terraform Configuration



The repository contains Terraform configurations for primary and disaster recovery environments.



The current DR Terraform configuration uses read-only data sources to reference existing infrastructure.



Navigate to the DR environment:



```bash

cd terraform/environments/disaster-recovery

```



Initialize Terraform:



```bash

terraform init

```



Format the configuration:



```bash

terraform fmt -check

```



Validate the configuration:



```bash

terraform validate

```



Review infrastructure information:



```bash

terraform plan

```



The current DR configuration reads existing resources and exposes their details through outputs. It does not provision or modify infrastructure.



Do not run `terraform apply` as part of this read-only validation procedure.



## 9. Disaster Recovery Validation



The following checks were performed:



1\. Cross-region recovery points were available in us-east-2.

2\. EC2 restoration completed successfully.

3\. The restored EC2 instance started successfully.

4\. Apache returned HTTP 200 OK.

5\. S3 application backup data was downloaded.

6\. Restored application data was verified.

7\. DR SNS direct email delivery was tested successfully.



## 10. Security Recommendations



- Use IAM roles and least-privilege policies.

- Enable MFA for privileged AWS accounts.

- Protect AWS credentials and private keys.

- Encrypt backup resources using AWS KMS.

- Avoid exposing unnecessary EC2 ports.

- Keep Terraform state and sensitive variable files out of GitHub.

- Review AWS Backup retention and recovery-point availability regularly.



## 11. Important Notes



This guide documents the implemented project configuration and validation process.



The configured backup schedule provides a 12-hour target RPO for EC2/EBS, assuming successful backups and usable recovery points.



Actual RTO has not yet been measured. A timed disaster recovery exercise is required to establish the recovery duration.



The project uses existing AWS resources. Avoid recreating or deleting resources without reviewing the impact and obtaining approval.
