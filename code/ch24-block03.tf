terraform {
  backend "s3" {
    bucket       = "<terraform-state-bucket>"
    key          = "book18/network/terraform.tfstate"
    region       = "ap-southeast-1"
    use_lockfile = true
    encrypt      = true
  }
}
