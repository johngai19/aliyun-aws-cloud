resource "alicloud_vpc" "main" {
  vpc_name   = "book18-demo-vpc"
  cidr_block = "10.0.0.0/16"
}

resource "alicloud_vswitch" "public" {
  count        = 2
  vswitch_name = "book18-demo-public-${count.index}"
  vpc_id       = alicloud_vpc.main.id
  cidr_block   = cidrsubnet(alicloud_vpc.main.cidr_block, 8, count.index)
  zone_id      = data.alicloud_zones.main.zones[count.index].id
}

resource "alicloud_vswitch" "private" {
  count        = 2
  vswitch_name = "book18-demo-private-${count.index}"
  vpc_id       = alicloud_vpc.main.id
  cidr_block   = cidrsubnet(alicloud_vpc.main.cidr_block, 8, count.index + 10)
  zone_id      = data.alicloud_zones.main.zones[count.index].id
}

resource "alicloud_nat_gateway" "main" {
  vpc_id           = alicloud_vpc.main.id
  vswitch_id       = alicloud_vswitch.public[0].id
  nat_gateway_name = "book18-demo-nat"
}
