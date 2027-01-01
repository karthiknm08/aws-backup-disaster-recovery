# AWS Backup and Disaster Recovery System



## 1. Project Overview



This project implements an AWS Backup and Disaster Recovery solution designed to protect application infrastructure and data against accidental failures and regional outages.



The solution uses automated backups, cross-region backup copies, encryption, and EC2 restoration to support disaster recovery in a secondary AWS region.



## 2. Project Objectives



- Protect EC2 and EBS resources using AWS Backup.

- Configure scheduled backups with defined retention.

- Replicate backup recovery points across AWS regions.

- Enable disaster recovery in a secondary region.

- Protect backup data using AWS KMS encryption.

- Recover application data stored in Amazon S3.

- Configure email notifications for backup and recovery events.

- Validate recovery through EC2 restoration and application availability checks.



## 3. AWS Architecture



**Primary Region:** us-east-1 (N. Virginia)



**Disaster Recovery Region:** us-east-2 (Ohio)



### Primary Region Components



- Amazon EC2 – Hosts the primary application environment.

- Amazon EBS – Provides persistent storage for EC2.

- AWS Backup – Manages scheduled backups and retention.

- AWS Backup Vault – Stores backup recovery points.

- AWS KMS – Provides encryption for backup resources.

- Amazon SNS – Sends backup notifications through email.



### Disaster Recovery Components



- AWS Backup Vault – Stores cross-region backup copies.

- Amazon EC2 – Hosts the restored disaster recovery instance.

- Amazon VPC and Subnet – Provide DR network infrastructure.

- AWS KMS – Supports encryption of restored resources.

- Amazon SNS – Delivers disaster recovery notifications.



### Application Data Protection



Amazon S3 is used to store application backup data. The application backup file was downloaded and its restored content was verified.



## 4. Backup and Recovery Workflow



1. AWS Backup executes scheduled EC2/EBS backups in the primary region.

2. Recovery points are stored in the primary backup vault.

3. Cross-region backup copies are transferred to the DR region.

4. Recovery points are verified in the DR backup vault.

5. An EC2 instance is restored from a DR recovery point.

6. The restored instance is started and its web server availability is checked.

7. Amazon S3 application backup data is downloaded and verified.

8. Amazon SNS provides email notifications for configured backup and recovery events.



## 5. Backup Configuration



| Parameter | Configuration |

|---|---|

| Primary Region | us-east-1 |

| DR Region | us-east-2 |

| Backup Frequency | Twice daily |

| Backup Retention | 7 days |

| Cross-Region Copy | Enabled |

| Target RPO | 12 hours for EC2/EBS |



The 12-hour RPO is a target based on the scheduled backup interval and assumes successful backups and usable DR recovery points.



## 6. Disaster Recovery Validation



The following operations were successfully demonstrated:



- Cross-region backup recovery points available in us-east-2.

- EC2 restoration completed in the DR region.

- Restored EC2 instance successfully started.

- Apache web server returned HTTP 200 OK.

- Application backup file downloaded from Amazon S3.

- Restored application file content verified.

- DR SNS email delivery tested successfully.



Note: Direct SNS email delivery was verified in the DR region. Actual AWS Backup event-triggered email delivery in the DR region remains to be verified.



## 7. Infrastructure as Code



Terraform is included to reference existing disaster recovery infrastructure through read-only data sources.



The DR Terraform configuration reads existing VPC, subnet, and EC2 information and exposes their details through outputs.



No infrastructure creation, modification, or deletion is performed by this read-only configuration.



## 8. Project Limitations and Future Improvements



- Measure actual Recovery Time Objective (RTO) through a timed recovery exercise.

- Establish a separate RPO for Amazon S3 application data.

- Verify actual AWS Backup event-triggered notifications in the DR region.

- Expand Terraform configurations for infrastructure provisioning after appropriate planning and approval.

- Improve recovery automation and operational monitoring.



## 9. Conclusion



This project demonstrates a practical AWS disaster recovery implementation using scheduled backups, cross-region backup copies, encryption, EC2 restoration, S3 application data recovery, and SNS notifications.



It provides hands-on experience with AWS Backup, EC2, EBS, S3, VPC, KMS, SNS, and Terraform, while demonstrating how cloud infrastructure can be recovered in a secondary AWS region.
