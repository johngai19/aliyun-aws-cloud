resource "alicloud_kms_key" "main" {
  description            = "book18 demo key"
  pending_window_in_days = "7"
  status                 = "Enabled"
}

resource "alicloud_oss_bucket" "demo" {
  bucket = "<demo-bucket-name>"
  tags = {
    Name = "book18-demo-bucket"
    env  = "demo"
  }
  server_side_encryption_rule {
    sse_algorithm     = "KMS"
    kms_master_key_id = alicloud_kms_key.main.id
  }
}
