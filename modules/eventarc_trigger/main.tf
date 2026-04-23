resource "google_eventarc_trigger" "this" {
  name                    = var.name
  project                 = var.project
  location                = var.location
  event_data_content_type = var.event_data_content_type
  service_account         = var.service_account

  destination {
    workflow = var.workflow
  }

  matching_criteria {
    attribute = "bucket"
    value     = var.bucket_name
  }

  matching_criteria {
    attribute = "type"
    value     = "google.cloud.storage.object.v1.finalized"
  }
}