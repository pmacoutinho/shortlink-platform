#!/usr/bin/env bash
# Runs inside the LocalStack container once it is ready.
#
# Creates the click event queue and its dead letter queue, wired with a
# redrive policy: after 5 failed processing attempts a message moves to the
# DLQ instead of retrying forever. Mirrors what modules/data creates in AWS,
# so the consumer behaves the same locally and in the cluster.
set -euo pipefail

REGION="${AWS_DEFAULT_REGION:-eu-west-1}"

awslocal sqs create-queue \
  --queue-name shortlink-clicks-dlq \
  --region "$REGION" >/dev/null

DLQ_ARN=$(awslocal sqs get-queue-attributes \
  --queue-url "http://localhost:4566/000000000000/shortlink-clicks-dlq" \
  --attribute-names QueueArn \
  --region "$REGION" \
  --query 'Attributes.QueueArn' --output text)

awslocal sqs create-queue \
  --queue-name shortlink-clicks \
  --region "$REGION" \
  --attributes "$(cat <<JSON
{
  "VisibilityTimeout": "30",
  "MessageRetentionPeriod": "345600",
  "ReceiveMessageWaitTimeSeconds": "20",
  "RedrivePolicy": "{\"deadLetterTargetArn\":\"${DLQ_ARN}\",\"maxReceiveCount\":\"5\"}"
}
JSON
)" >/dev/null

echo "localstack: created shortlink-clicks and shortlink-clicks-dlq"
