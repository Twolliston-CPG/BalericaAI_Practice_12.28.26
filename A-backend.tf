terraform {
  backend "s3" {
    bucket = "terraformdatafilesdec01tw"
    key    = "master/BalericaAI_Practice_12.28.26/state"
    region = "us-east-1"
  }
}
