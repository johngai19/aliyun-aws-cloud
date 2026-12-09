aws autoscaling create-auto-scaling-group \
  --auto-scaling-group-name web-asg \
  --launch-template LaunchTemplateName=web-template,Version=1 \
  --min-size 2 \
  --max-size 10 \
  --desired-capacity 2 \
  --vpc-zone-identifier subnet-xxxxxxxxxxxx,subnet-yyyyyyyyyyyy \
  --health-check-type ELB \
  --health-check-grace-period 300 \
  --tags ResourceType=auto-scaling-group,Tags=[{Key=Name,Value=web-asg}]
