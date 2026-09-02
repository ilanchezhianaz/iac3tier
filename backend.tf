terraform {
  backend "s3" {
    bucket = "ilan-s3-tfstate"
    key    = "3tier/terraform.tfstate"
    region = "ap-southeast-1"
  }
}