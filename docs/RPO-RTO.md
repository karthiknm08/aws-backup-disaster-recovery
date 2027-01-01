# Recovery Point Objective (RPO) and Recovery Time Objective (RTO)

## 1. Project Overview

This document describes the recovery objectives for the AWS Backup and Disaster Recovery System.

The solution uses AWS Backup, Amazon S3, cross-region backup copies and EC2 restoration to support disaster recovery.

## 2. Recovery Point Objective (RPO)

RPO defines the maximum targeted amount of data loss measured in time.

### Backup Configuration

| Parameter | Configuration |
|---|---|
| Primary Region | us-east-1 |
| DR Region | us-east-2 |
| Backup Frequency | Twice daily |
| Backup Schedule | 12:30 AM and 12:30 PM IST |
| Backup Retention | 7 days |
| Cross-Region Copy | Enabled |

### RPO Target

Target RPO: 12 hours for the twice-daily EC2/EBS backup schedule.

Note: This is a target based on the configured schedule. Actual data loss depends on the latest successful and usable recovery point.

The S3 application backup has a separate recovery-point objective that has not yet been established.

The RPO target assumes scheduled backups complete successfully and usable recovery points are available in the DR region.

## 3. Recovery Time Objective (RTO)

RTO defines the maximum acceptable time required to restore services following a disaster.

### Recovery Process

1. Identify the disaster or production failure.
2. Locate the latest usable recovery point in the DR backup vault.
3. Restore the EC2 instance in us-east-2.
4. Verify the restored EC2 instance is running.
5. Verify application and web server availability.
6. Confirm successful HTTP response.

### RTO Measurement

RTO Target: To be defined.

Actual RTO: Not yet measured.

RTO should be measured from the start of the declared recovery exercise until service is successfully restored.

RTO = Service restoration time - Recovery start time.

A measured recovery duration will be documented after a timed recovery exercise.

## 4. Disaster Recovery Validation

The following recovery operations have been successfully verified:

- Cross-region backup copies available in us-east-2.
- AWS Backup EC2 restoration completed.
- Restored EC2 instance successfully started.
- Apache web server responded with HTTP 200 OK.
- Application backup file successfully downloaded from Amazon S3.
- Restored application file content verified.

## 5. Disaster Recovery Resources

| Resource | Value |
|---|---|
| DR Region | us-east-2 |
| DR VPC | vpc-02a4694b0139da96d |
| DR Subnet | subnet-0c42bdce181052db8 |
| Restored EC2 | i-0003d2ed41bef6788 |
| Instance Type | t3.micro |
| Web Server | Apache |

## 6. Conclusion

The disaster recovery solution successfully demonstrated cross-region backup, EC2 restoration, application data recovery and website availability.

The configured backup schedule provides a 12-hour target RPO for EC2/EBS protection.

Actual RTO measurement and validation remain future activities.
