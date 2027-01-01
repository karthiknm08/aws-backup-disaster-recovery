# AWS Backup and Disaster Recovery Architecture

## 1. Architecture Overview

This project implements an AWS Backup and Disaster Recovery solution using two AWS regions.

The primary environment operates in US East (N. Virginia), while the disaster recovery environment operates in US East (Ohio).

The architecture protects EC2 infrastructure and application data through scheduled backups, encrypted backup storage and cross-region backup copies.

## 2. AWS Regional Architecture

| Component | Primary Region | DR Region |
|---|---|---|
| AWS Region | us-east-1 | us-east-2 |
| EC2 | Production instance | Restored instance |
| EBS | Production storage | Restored storage |
| AWS Backup Vault | Production-Backup-Vault | DR-Backup-Vault |
| KMS | Backup encryption | DR encryption |
| SNS | Backup notifications | DR notifications |
| VPC | Primary network | DR network |

## 3. Primary Region Components

The primary region (`us-east-1`) contains:

- Amazon EC2 production instance.
- Amazon EBS storage volume.
- AWS Backup plan and backup vault.
- AWS KMS encryption.
- Amazon S3 application backup data.
- Amazon SNS notification topic.

AWS Backup protects the production EC2/EBS resources according to the configured backup schedule.

## 4. Disaster Recovery Region Components

The DR region (`us-east-2`) contains:

- DR backup vault.
- Cross-region backup recovery points.
- Dedicated VPC and subnet.
- Restored EC2 instance.
- Encrypted EBS storage.
- AWS KMS encryption key.
- Amazon SNS notification topic.

The restored EC2 instance provides an environment for recovering application services.

## 5. Backup Architecture

### Scheduled Backup

The AWS Backup plan is configured to run twice daily.

| Parameter | Configuration |
|---|---|
| Backup frequency | Twice daily |
| Schedule | 12:30 AM and 12:30 PM IST |
| Retention | 7 days |
| Cross-region copy | Enabled |
| Source region | us-east-1 |
| Destination region | us-east-2 |

### Cross-Region Backup Flow

1. AWS Backup starts a scheduled backup in the primary region.
2. EC2/EBS recovery points are created.
3. Backup copies are transferred to the DR region.
4. Recovery points are stored in the DR backup vault.
5. The recovery points can be used for disaster recovery.

## 6. Application Data Backup

Amazon S3 stores the application's backup data.

The project uses the following S3 object:

`application-backup/app-data.txt`

The backup file was downloaded and its content was successfully verified during the recovery exercise.

## 7. Disaster Recovery Workflow

1. Identify a production failure.
2. Check available recovery points in the DR backup vault.
3. Select the latest suitable recovery point.
4. Restore the EC2 instance in us-east-2.
5. Verify the restored instance and networking.
6. Start and verify the Apache web server.
7. Test application availability using HTTP.
8. Recover and verify application data from S3.

## 8. Encryption and Security

The architecture uses AWS KMS to protect backup and storage data.

Security measures include:

- Encrypted EBS volumes.
- Encrypted AWS Backup recovery points.
- IAM permissions for AWS service operations.
- Separate primary and DR regional resources.
- SNS email notifications.
- Restricted network access through security groups.

## 9. Monitoring and Notifications

Amazon SNS provides email notifications for backup and recovery events.

The configured notification events include:

- Backup job started.
- Backup job completed.
- Backup job failed.
- Copy job started.
- Copy job successful.
- Copy job failed.
- Restore job started.
- Restore job completed.
- Restore job failed.

Direct SNS email delivery in the DR region was tested successfully. Actual AWS Backup event-triggered email delivery in the DR region remains unverified.

## 10. Terraform Integration

Terraform is included in the project for infrastructure configuration management.

The current DR Terraform configuration uses read-only data sources to reference:

- Existing DR VPC.
- Existing DR subnet.
- Existing restored EC2 instance.

The current Terraform configuration does not create, modify or delete these existing DR resources.

## 11. Recovery Objectives

- Target RPO: 12 hours for EC2/EBS based on the twice-daily backup schedule.
- Actual RPO: Depends on the latest successful and usable recovery point.
- Target RTO: Not yet defined.
- Actual RTO: Not yet measured.

## 12. Conclusion

The architecture demonstrates cross-region AWS backup, encrypted recovery points, EC2 restoration, application data recovery and service availability validation.

It provides a foundation for improving business continuity and disaster recovery capabilities using AWS services.