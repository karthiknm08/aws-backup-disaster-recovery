# AWS Backup and Disaster Recovery System

## Project Overview

This project demonstrates an AWS Backup and Disaster Recovery solution designed to protect EC2 instances, EBS volumes and application data using automated backups and cross-region recovery.

## Architecture

### AWS Regions
- Primary Region: US East 1 (N. Virginia)
- Disaster Recovery Region: US East 2 (Ohio)

### AWS Services
- Compute: Amazon EC2
- Block Storage: Amazon EBS
- Object Storage: Amazon S3
- Backup Management: AWS Backup
- Backup Encryption: AWS KMS
- Cross-Region Protection: AWS Backup Copy
- Notifications: Amazon SNS
- Infrastructure as Code: Terraform

### Disaster Recovery Workflow
1. Production EC2 and EBS resources operate in the primary region.
2. AWS Backup protects production resources using backup plans.
3. Recovery points are copied to the DR region.
4. DR recovery points are stored in the DR backup vault.
5. EC2 instances can be restored in the DR region.
6. Application files are backed up and recovered through Amazon S3.
7. Amazon SNS sends backup, copy and restore notifications.
8. Terraform data sources read and verify existing DR infrastructure.

## Project Objectives

- Create and protect production EC2 instances.
- Configure AWS Backup vaults and backup plans.
- Back up application files to Amazon S3.
- Copy EC2 recovery points to another AWS region.
- Restore EC2 instances in the DR region.
- Configure backup notifications.
- Document the recovery process.

## Repository Structure

- `docs/` – Project documentation.
- `screenshots/` – AWS implementation screenshots.
- `scripts/` – Backup and restore automation scripts.
- `application/` – Disaster recovery dashboard.
- `terraform/` – Terraform configurations for primary and DR environments, including read-only references to existing DR resources.

## Disaster Recovery Strategy

Backup and Restore using AWS Backup with cross-region recovery points.

## Implementation Status

- [x] Production EC2 setup
- [x] AWS Backup vault configuration
- [x] Backup plan configuration
- [x] S3 application backup
- [x] Cross-region backup copy
- [x] SNS notification configuration
- [x] Primary email notification verification
- [x] DR SNS email delivery test
- [x] EC2 recovery in DR region
- [x] S3 data recovery
- [x] DR infrastructure Terraform configuration
- [ ] Actual DR AWS Backup event email verification
- [ ] Architecture diagram
- [ ] Final project documentation

## Disaster Recovery Validation

### Cross-Region EC2 Recovery

Successfully restored the production EC2 instance using AWS Backup in the disaster recovery region (US East – Ohio, `us-east-2`).

**Recovery Details:**

| Parameter | Result |
|---|---|
| Disaster Recovery Region | us-east-2 |
| Restored EC2 Instance | i-0003d2ed41bef6788 |
| Instance State | Running |
| Private IP | 10.20.1.37 |
| Public IP | 18.225.201.19 |
| Web Server | Apache |
| HTTP Validation | HTTP 200 OK |

### Validation Results

- [x] AWS Backup restore job completed.
- [x] Restored EC2 instance started successfully.
- [x] Apache web server responded successfully.
- [x] Website accessible through the restored instance's public IP.
- [x] HTTP response verified using curl.

### Disaster Recovery Evidence

Screenshots are available in [`screenshots/disaster-recovery/`](screenshots/disaster-recovery/):

- `restore-job-completed.png`
- `restored-ec2-running.png`
- `restored-website.png`
- `http-200-response.png`
- `dr-ec2-restored.png`

**Result:** Cross-region EC2 restoration and website availability were successfully validated.

## S3 Backup and Restoration Validation

Successfully verified the application backup stored in Amazon S3.

### S3 Recovery Details

| Parameter | Result |
|---|---|
| S3 Bucket | karthik-dr-backup-unique-id |
| Backup File | application-backup/app-data.txt |
| File Size | 30 bytes |
| Download Status | Successful |
| Content Verification | Successful |

### Validation Results

- [x] Application backup file found in S3.
- [x] Backup file downloaded successfully.
- [x] Restored file content verified.
- [x] S3 recovery evidence captured.

**Verified restored content:**

`Production application backup`

### S3 Evidence

Screenshot: `screenshots/s3/s3-backup-restoration-verified.png`

**Result:** S3 backup file retrieval and content verification completed successfully.

## AWS Backup Notifications

Configured Amazon SNS notifications across two AWS regions.

### Primary Region
- **Region:** us-east-1
- **Backup Vault:** Default
- **SNS Topic:** DR-Backup-Notifications
- **Email Subscription:** Registered
- **Notification Configuration:** Verified
- **Email Delivery:** Successfully verified using a completed backup job event.

### Disaster Recovery Region
- **Region:** us-east-2
- **Backup Vault:** DR-Backup-Vault
- **SNS Topic:** DR-Backup-Notifications
- **Email Subscription:** Registered
- **Notification Configuration:** Verified

### Monitored Events
- Backup job started, completed and failed.
- Copy job started, successful and failed.
- Restore job started, completed and failed.

### Evidence Screenshots
- Primary notification configuration: `screenshots/notifications/primary-notifications.png`
- DR notification configuration: `screenshots/notifications/dr-notifications.png`
- Primary email notification: `screenshots/notifications/primary-email-notification.png`
- DR email subscription: `screenshots/notifications/dr-email-subscription.png`

**Note:** DR SNS email delivery was successfully verified using a direct test notification. Actual AWS Backup event-triggered email delivery in the DR region remains to be verified.

