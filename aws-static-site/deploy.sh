#!/usr/bin/env bash
# Creates an S3 bucket, uploads a static site, and enables public
# static website hosting.
set -euo pipefail

: "${BUCKET_NAME:?Set BUCKET_NAME to a globally-unique bucket name first}"
REGION="${AWS_REGION:-us-east-1}"

echo "Creating bucket: $BUCKET_NAME"
if [ "$REGION" = "us-east-1" ]; then
  aws s3api create-bucket --bucket "$BUCKET_NAME"
else
  aws s3api create-bucket --bucket "$BUCKET_NAME" \
    --create-bucket-configuration LocationConstraint="$REGION"
fi

echo "Allowing public access at the bucket level..."
aws s3api put-public-access-block \
  --bucket "$BUCKET_NAME" \
  --public-access-block-configuration \
  "BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false"

echo "Uploading site files..."
aws s3 cp site/index.html "s3://$BUCKET_NAME/index.html"
aws s3 cp site/error.html "s3://$BUCKET_NAME/error.html"

echo "Applying public-read bucket policy..."
sed "s/__BUCKET_NAME__/$BUCKET_NAME/g" bucket-policy.template.json > /tmp/bucket-policy.json
aws s3api put-bucket-policy --bucket "$BUCKET_NAME" --policy file:///tmp/bucket-policy.json

echo "Enabling static website hosting..."
aws s3api put-bucket-website --bucket "$BUCKET_NAME" --website-configuration '{
  "IndexDocument": {"Suffix": "index.html"},
  "ErrorDocument": {"Key": "error.html"}
}'

echo "Website endpoint:"
echo "http://$BUCKET_NAME.s3-website-$REGION.amazonaws.com"
