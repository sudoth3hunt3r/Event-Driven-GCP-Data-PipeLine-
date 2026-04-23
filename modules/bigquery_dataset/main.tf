resource "google_bigquery_dataset" "this" {
  dataset_id                 = var.dataset_id
  project                    = var.project
  location                   = var.location
  delete_contents_on_destroy = var.delete_contents_on_destroy
  is_case_insensitive        = var.is_case_insensitive
  max_time_travel_hours      = var.max_time_travel_hours

  access {
    role          = "OWNER"
    special_group = "projectOwners"
  }

  access {
    role          = "OWNER"
    user_by_email = var.owner_user
  }

  access {
    role          = "READER"
    special_group = "projectReaders"
  }

  access {
    role          = "WRITER"
    special_group = "projectWriters"
  }
}