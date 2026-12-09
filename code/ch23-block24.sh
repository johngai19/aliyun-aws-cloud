#!/bin/bash
set -euo pipefail
REGION="ap-southeast-1"
OUT="instances-${REGION}-$(date +%F).csv"
echo "instance_id,instance_name,instance_type,status,private_ip" > "$OUT"
aws ec2 describe-instances --region "$REGION" \
  --query 'Reservations[].Instances[]' --output json \
  | jq -r '.[] | [.InstanceId, ([.Tags[]? | select(.Key=="Name") | .Value][0] // ""), .InstanceType, .State.Name, .PrivateIpAddress] | @csv' >> "$OUT"
echo "Wrote $OUT"
wc -l "$OUT"
