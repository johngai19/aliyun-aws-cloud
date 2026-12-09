# AWS：创建一条多地域跟踪，把管理事件投递到 S3 存储桶
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <bucket-name> \
  --is-multi-region-trail \
  --include-global-service-events \
  --region <region>

# AWS：启动跟踪
aws cloudtrail start-logging \
  --name <trail-name> \
  --region <region>

# AWS：查询过去 90 天的事件历史
aws cloudtrail lookup-events \
  --lookup-attributes AttributeKey=EventName,AttributeValue=ConsoleLogin \
  --region <region>
