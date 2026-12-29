# AWS Backup and Disaster Recovery System

## Project Overview

This project demonstrates an AWS Backup and Disaster Recovery solution designed to protect EC2 instances, EBS volumes and application data using automated backups and cross-region recovery.

## Architecture

- Primary Region: US East 1 (N. Virginia)
- Disaster Recovery Region: US East 2 (Ohio)
- Compute: Amazon EC2
- Storage: Amazon EBS and Amazon S3
- Backup: AWS Backup
- Backup Copy: Cross-Region Backup
- Monitoring: Amazon EventBridge and Amazon SNS
- Infrastructure as Code: Terraform (planned)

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
- `terraform/` – Infrastructure as Code (planned).

## Disaster Recovery Strategy

Backup and Restore using AWS Backup with cross-region recovery points.

## Implementation Status

- [ ] Production EC2 setup
- [ ] AWS Backup vault configuration
- [ ] Backup plan configuration
- [ ] S3 application backup
- [ ] Cross-region backup copy
- [ ] EventBridge and SNS notifications
- [ ] EC2 recovery in DR region
- [ ] S3 data recovery
- [ ] Project documentation
- [ ] Terraform automation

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

**Note:** Actual DR-region email delivery is pending verification.

