terraform {
  # bucket is passed at init time: -backend-config="bucket=<state_bucket output of bootstrap>"
  backend "s3" {
    key          = "infra/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}