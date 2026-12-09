#!/bin/bash
set -euo pipefail
REGION="cn-hangzhou"
OUT="instances-${REGION}-$(date +%F).csv"
echo "instance_id,instance_name,instance_type,status,private_ip" > "$OUT"
aliyun ecs DescribeInstances --RegionId "$REGION" --PageSize 100 --output json \
  | jq -r '.Instances.Instance[] | [.InstanceId, .InstanceName, .InstanceType, .Status, (.InnerIpAddress.IpAddress[0] // "")] | @csv' >> "$OUT"
echo "Wrote $OUT"
wc -l "$OUT"
