resource "google_service_account" "this" {
  account_id   = var.account_id
  project      = var.project
  display_name = var.display_name
  description  = var.description
}