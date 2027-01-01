# AWS Disaster Recovery Guide

## 1. Overview

This document describes the disaster recovery procedure for the AWS Backup and Disaster Recovery System.

The solution uses AWS Backup, cross-region backup copies, Amazon S3 and EC2 restoration to recover application infrastructure in the disaster recovery (DR) region.

## 2. AWS Regions

| Environment | Region |
|---|---|
| Primary | us-east-1 |
| Disaster Recovery | us-east-2 |

## 3. Disaster Recovery Architecture

The primary environment contains the production EC2 instance, EBS storage and AWS Backup configuration.

AWS Backup creates scheduled backups and copies recovery points to the DR region.

The DR environment contains a separate backup vault, VPC, subnet and restored EC2 instance.

## 4. Disaster Recovery Procedure

### Step 1: Identify the Failure

Identify the production failure and determine whether disaster recovery is required.

Check the status of the primary EC2 instance and assess application availability.

### Step 2: Locate a Recovery Point

Open the AWS Backup console.

1. Select the DR region: us-east-2.
2. Open Backup vaults.
3. Select `DR-Backup-Vault`.
4. Review the available recovery points.
5. Identify the latest successful and usable recovery point.

CLI verification:

```bash
aws backup list-recovery-points-by-backup-vault \
  --region us-east-2 \
  --backup-vault-name DR-Backup-Vault \
  --output table
```

### Step 3: Restore the EC2 Instance

1. Select the required recovery point.
2. Choose Restore.
3. Configure the required EC2 restore settings.
4. Select the DR VPC and subnet.
5. Review security group and networking settings.
6. Start the restoration process.
7. Wait until the restore job completes.

Do not overwrite or delete existing recovery resources without reviewing the impact.

### Step 4: Verify the Restored EC2 Instance

The restored EC2 instance used in this project is:

| Parameter | Value |
|---|---|
| Region | us-east-2 |
| Instance ID | i-0003d2ed41bef6788 |
| Instance Type | t3.micro |
| VPC | vpc-02a4694b0139da96d |
| Subnet | subnet-0c42bdce181052db8 |
| Private IP | 10.20.1.37 |
| Public IP | 18.225.201.19 |

Verify the instance:

```bash
aws ec2 describe-instances \
  --region us-east-2 \
  --instance-ids i-0003d2ed41bef6788 \
  --query 'Reservations[0].Instances[0].{State:State.Name,PublicIP:PublicIpAddress,PrivateIP:PrivateIpAddress}' \
  --output table
```

Confirm that the instance state is `running`.

### Step 5: Verify Application Availability

The restored instance runs the Apache web server.

Test the application endpoint:

```bash
curl -I http://18.225.201.19
```

A successful HTTP response of `200 OK` confirms that the web server is responding.

### Step 6: Recover S3 Application Data

The project also uses Amazon S3 to store application backup data.

Bucket:

`karthik-dr-backup-unique-id`

Object:

`application-backup/app-data.txt`

Download the backup file:

```bash
aws s3 cp \
  s3://karthik-dr-backup-unique-id/application-backup/app-data.txt \
  ./app-data-restored.txt
```

Verify the restored content:

```bash
cat app-data-restored.txt
```

Expected content:

```text
Production application backup
```

### Step 7: Verify Notifications

The project uses Amazon SNS for backup and disaster recovery notifications.

SNS topics:

- Primary: `DR-Backup-Notifications` in us-east-1.
- DR: `DR-Backup-Notifications` in us-east-2.

The DR SNS email delivery was successfully verified using a direct SNS publish test.

**Note:** Actual AWS Backup event-triggered email delivery in the DR region has not yet been independently verified.

## 5. Disaster Recovery Validation

The following operations have been demonstrated successfully:

- Cross-region backup copies available in us-east-2.
- DR recovery points verified.
- EC2 instance restored in the DR region.
- Restored EC2 instance successfully started.
- Apache web server returned HTTP 200 OK.
- S3 application backup file downloaded successfully.
- Restored application file content verified.
- DR SNS direct email notification tested successfully.

## 6. Recovery Objectives

| Objective | Status |
|---|---|
| EC2/EBS target RPO | 12 hours |
| Actual RPO | Depends on latest successful recovery point |
| Target RTO | Not yet defined |
| Actual RTO | Not yet measured |

The 12-hour RPO is based on the configured twice-daily backup schedule and assumes successful backups and usable recovery points.

A timed recovery exercise is required to establish the actual RTO.

## 7. Security Considerations

- Use IAM roles and least-privilege permissions.
- Protect AWS credentials and private keys.
- Use encrypted backup vaults and EBS volumes.
- Restrict access to production and DR resources.
- Review security groups and network access.
- Avoid deleting recovery points before confirming retention requirements.
- Never commit AWS credentials or sensitive backup files to GitHub.

## 8. Important Notes

This project demonstrates cross-region backup, EC2 restoration, application data recovery and service availability validation.

Terraform currently uses read-only data sources to reference existing DR infrastructure. It does not provision or modify the existing DR resources.

Actual RTO measurement and DR AWS Backup event-triggered email verification remain future validation activities.