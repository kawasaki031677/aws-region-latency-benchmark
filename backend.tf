terraform {
  backend "s3" {
    bucket         = "example-terraform-state"
    key            = "global/terraform.tfstate"
    region         = "ap-northeast-1"
    dynamodb_table = "example-terraform-lock"
    encrypt        = true
  }
}