terraform {
  backend "s3" {
    bucket = "sctp-tfstate-ce13"
    key    = "jeffery-S3-2.7/terraform.tfstate"
    region = "us-east-1"
  }
}