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

## Author

Cloud and DevOps Engineering Project
