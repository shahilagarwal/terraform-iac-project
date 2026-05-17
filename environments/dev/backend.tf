terraform {
  backend "s3" {
    bucket       = "terraform-state-bucket-8340"
    key          = "dev/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
    encrypt      = true
  }
}