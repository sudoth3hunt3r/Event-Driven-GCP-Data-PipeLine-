resource "google_workflows_workflow" "this" {
  name            = var.name
  project         = var.project
  region          = var.region
  service_account = var.service_account
  source_contents = var.source_contents
}