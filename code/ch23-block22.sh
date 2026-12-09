#!/bin/bash
set -euo pipefail
REGION="ap-southeast-1"
TAG_KEY="env"
TAG_VALUE="prod"
INSTANCE_IDS=$(aws ec2 describe-instances --region "$REGION" --filters "Name=instance-state-name,Values=running" --query 'Reservations[].Instances[].InstanceId' --output text)
for id in $INSTANCE_IDS; do
  echo "Tagging $id"
  aws ec2 create-tags --region "$REGION" --resources "$id" --tags "Key=$TAG_KEY,Value=$TAG_VALUE"
done
echo "Done."
