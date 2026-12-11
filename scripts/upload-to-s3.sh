#!/usr/bin/env bash

set -euo pipefail

# Configuration
S3_BUCKET="${S3_BUCKET:?S3_BUCKET is required}"
AWS_REGION="${AWS_REGION:-ap-southeast-2}"
BUILD_NUMBER="${BUILD_NUMBER:-local}"

# Deployment package
ARTIFACT="dist/deployment.zip"

# Validate package
if [ ! -f "$ARTIFACT" ]; then
    echo "ERROR: Deployment package not found: $ARTIFACT"
    exit 1
fi

# Generate S3 destination
S3_KEY="teamcity/${BUILD_NUMBER}/deployment.zip"

echo "Uploading deployment package to S3..."

aws s3 cp "$ARTIFACT" \
    "s3://${S3_BUCKET}/${S3_KEY}" \
    --region "$AWS_REGION"

echo "Upload completed successfully!"

echo "S3 destination:"
echo "s3://${S3_BUCKET}/${S3_KEY}"
