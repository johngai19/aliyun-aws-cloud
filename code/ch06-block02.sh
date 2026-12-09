aws ec2 create-vpc --cidr-block 10.0.0.0/16 --tag-specifications 'ResourceType=vpc,Tags=[{Key=Name,Value=<VPC名称>}]'
aws ec2 create-subnet --vpc-id <VPC标识> --availability-zone <可用区> --cidr-block 10.0.0.0/24
aws ec2 create-route-table --vpc-id <VPC标识>
aws ec2 associate-route-table --route-table-id <路由表标识> --subnet-id <子网标识>
aws ec2 create-route --route-table-id <路由表标识> --destination-cidr-block 0.0.0.0/0 --gateway-id <网关标识>
aws ec2 describe-vpcs --region <地域>
aws ec2 describe-subnets --filters Name=vpc-id,Values=<VPC标识>
