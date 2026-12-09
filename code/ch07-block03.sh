aws ec2 create-network-acl --vpc-id <专有网络编号>
aws ec2 create-network-acl-entry --network-acl-id <网络 ACL 编号> \
  --rule-number 100 --protocol tcp --port-range From=80,To=80 \
  --cidr-block 0.0.0.0/0 --rule-action allow --ingress
aws ec2 create-network-acl-entry --network-acl-id <网络 ACL 编号> \
  --rule-number 100 --protocol tcp --port-range From=1024,To=65535 \
  --cidr-block 0.0.0.0/0 --rule-action allow --egress
