#!/bin/bash

set -euo pipefail

# AWS Backup and Disaster Recovery - S3 Backup Script

BUCKET_NAME="karthik-dr-backup-unique-id"
SOURCE_FILE="application/index.html"
S3_KEY="application-backup/index.html"

echo "Starting application backup..."

# Check AWS CLI availability
if ! command -v aws >/dev/null 2>&1; then
    echo "ERROR: AWS CLI is not installed."
    exit 1
fi

# Check source file
if [[ ! -f "$SOURCE_FILE" ]]; then
    echo "ERROR: Source file not found: $SOURCE_FILE"
    exit 1
fi

# Check AWS credentials
if ! aws sts get-caller-identity >/dev/null 2>&1; then
    echo "ERROR: AWS credentials are unavailable."
    exit 1
fi

echo "Uploading application data to S3..."

aws s3 cp "$SOURCE_FILE" "s3://${BUCKET_NAME}/${S3_KEY}"

echo "Backup upload completed successfully."