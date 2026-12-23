terraform {
  backend "s3" {
    bucket = "fjwu-techfest-state-ayesha"
    key    = "lab15/terraform.tfstate"
    region = "ap-south-1"
  }
}
