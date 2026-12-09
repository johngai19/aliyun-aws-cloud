# AWS：创建一把客户托管对称密钥
aws kms create-key \
  --description "<key-description>" \
  --key-usage ENCRYPT_DECRYPT \
  --key-spec SYMMETRIC_DEFAULT \
  --region <region>

# AWS：开启自动轮换，轮换周期 180 天
aws kms enable-key-rotation \
  --key-id <key-id> \
  --rotation-period-in-days 180 \
  --region <region>

# AWS：查看轮换状态
aws kms get-key-rotation-status \
  --key-id <key-id> \
  --region <region>

# AWS：安排删除，等待期 15 天
aws kms schedule-key-deletion \
  --key-id <key-id> \
  --pending-window-in-days 15 \
  --region <region>

# AWS：取消删除
aws kms cancel-key-deletion \
  --key-id <key-id> \
  --region <region>
