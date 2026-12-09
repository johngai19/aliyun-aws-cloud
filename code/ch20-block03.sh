# AWS：启用 Config 记录器并指定投递通道
aws configservice put-configuration-recorder \
  --configuration-recorder name=default,roleARN=arn:aws:iam::<account-id>:role/<config-role> \
  --region <region>

# AWS：添加一条托管规则，检查 S3 存储桶是否开启服务端加密
aws configservice put-config-rule \
  --config-rule ConfigRuleName=s3-bucket-server-side-encryption-enabled,Source='{Owner=AWS,SourceIdentifier=S3_BUCKET_SERVER_SIDE_ENCRYPTION_ENABLED}' \
  --region <region>
