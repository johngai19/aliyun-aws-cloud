# AWS：启用 GuardDuty 检测器
aws guardduty create-detector \
  --enable \
  --region <region>

# AWS：启用 Security Hub
aws securityhub enable-security-hub \
  --region <region>

# AWS：启用 AWS 基础安全最佳实践标准
aws securityhub batch-enable-standards \
  --standards-subscription-requests StandardsArn=arn:aws:securityhub:<region>::standards/aws-foundational-security-best-practices/v/1.0.0 \
  --region <region>
