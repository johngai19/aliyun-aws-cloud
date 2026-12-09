#!/bin/bash
set -euo pipefail
REGION="cn-hangzhou"
TAG_KEY="env"
TAG_VALUE="prod"
INSTANCE_IDS=$(aliyun ecs DescribeInstances --RegionId "$REGION" --PageSize 100 --output json | jq -r '.Instances.Instance[].InstanceId')
for id in $INSTANCE_IDS; do
  echo "Tagging $id"
  aliyun ecs TagResources --RegionId "$REGION" --ResourceType instance --ResourceId.1 "$id" --Tag.1.Key "$TAG_KEY" --Tag.1.Value "$TAG_VALUE"
done
echo "Done."
