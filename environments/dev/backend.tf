terraform {
  backend "gcs" {
    bucket = "example-terraform-state-dev"
    prefix = "data-platform/v1/dev"
  }
}
