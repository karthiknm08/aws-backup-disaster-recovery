#!/bin/bash

set -euo pipefail

# AWS Backup and Disaster Recovery - S3 Restore Script

BUCKET_NAME="karthik-dr-backup-unique-id"
S3_KEY="application-backup/index.html"
RESTORE_FILE="application/index-restored.html"

echo "Starting application data restoration..."

# Check AWS CLI
if ! command -v aws >/dev/null 2>&1; then
    echo "ERROR: AWS CLI is not installed."
    exit 1
fi

# Check AWS credentials
if ! aws sts get-caller-identity >/dev/null 2>&1; then
    echo "ERROR: AWS credentials are unavailable."
    exit 1
fi

# Prevent accidental overwrite
if [[ -e "$RESTORE_FILE" ]]; then
    echo "ERROR: Restore destination already exists: $RESTORE_FILE"
    echo "Choose another destination before restoring."
    exit 1
fi

mkdir -p "$(dirname "$RESTORE_FILE")"

echo "Downloading application data from S3..."

aws s3 cp "s3://${BUCKET_NAME}/${S3_KEY}" "$RESTORE_FILE"

echo "Restoration completed successfully."
echo "Restored file: $RESTORE_FILE"