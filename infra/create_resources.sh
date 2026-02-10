#!/bin/bash

export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
ENDPOINT="--endpoint-url=http://localhost:4566"

# Create S3 bucket
aws $ENDPOINT s3 mb s3://localstack-demo-bucket

# Create IAM role
aws $ENDPOINT iam create-role \
  --role-name lambda-role \
  --assume-role-policy-document file://infra/trust-policy.json

# Create Lambda
aws $ENDPOINT lambda create-function \
  --function-name s3-event-processor \
  --runtime python3.9 \
  --handler lambda_function.handler \
  --role arn:aws:iam::000000000000:role/lambda-role \
  --zip-file fileb://function.zip
