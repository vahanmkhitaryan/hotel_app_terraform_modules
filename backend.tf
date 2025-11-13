terraform {
  backend "s3" {
    bucket = "hotel-terraform-state-vahan"
    key    = "terraform.tfstate"
    region = "eu-north-1"
    encrypt = true
  }
}