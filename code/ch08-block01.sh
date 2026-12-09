aws elbv2 create-target-group --name <目标组名称> --protocol HTTP --port 80 \
  --vpc-id <专有网络编号> --target-type instance \
  --health-check-protocol HTTP --health-check-path /health \
  --health-check-interval-seconds 30 --healthy-threshold-count 2 \
  --unhealthy-threshold-count 3
aws elbv2 create-load-balancer --name <负载均衡名称> \
  --subnets <子网编号一> <子网编号二> --security-groups <安全组编号>
aws elbv2 create-listener --load-balancer-arn <负载均衡编号> \
  --protocol HTTP --port 80 \
  --default-actions Type=forward,TargetGroupArn=<目标组编号>
