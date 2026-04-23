module "raw_bucket" {
  source                      = "../../modules/gcs_bucket"
  name                        = "raw-data-landing-dev"
  project                     = var.project_id
  location                    = "US"
  storage_class               = "STANDARD"
  public_access_prevention    = "enforced"
  uniform_bucket_level_access = true
  force_destroy               = false
  requester_pays              = false
  default_event_based_hold    = false
  enable_object_retention     = false
}

module "raw_dataset" {
  source                    = "../../modules/bigquery_dataset"
  dataset_id                = "raw_dataset"
  project                   = var.project_id
  location                  = "US"
  delete_contents_on_destroy = false
  is_case_insensitive       = false
  max_time_travel_hours     = "168"
  owner_user                = "owner@example.com"
}

module "curated_dataset" {
  source                    = "../../modules/bigquery_dataset"
  dataset_id                = "curated_dataset"
  project                   = var.project_id
  location                  = "US"
  delete_contents_on_destroy = false
  is_case_insensitive       = false
  max_time_travel_hours     = "168"
  owner_user                = "owner@example.com"
}

module "analytics_dataset" {
  source                    = "../../modules/bigquery_dataset"
  dataset_id                = "analytics_dataset"
  project                   = var.project_id
  location                  = "US"
  delete_contents_on_destroy = false
  is_case_insensitive       = false
  max_time_travel_hours     = "168"
  owner_user                = "owner@example.com"
}

module "curated_dataset_v2" {
  source                    = "../../modules/bigquery_dataset"
  dataset_id                = "curated_dataset_v2"
  project                   = var.project_id
  location                  = "US"
  delete_contents_on_destroy = false
  is_case_insensitive       = false
  max_time_travel_hours     = "168"
  owner_user                = "owner@example.com"
}

module "analytics_dataset_v2" {
  source                    = "../../modules/bigquery_dataset"
  dataset_id                = "analytics_dataset_v2"
  project                   = var.project_id
  location                  = "US"
  delete_contents_on_destroy = false
  is_case_insensitive       = false
  max_time_travel_hours     = "168"
  owner_user                = "owner@example.com"
}

#module "workflow_track1" {
#  source          = "../../modules/workflow"
#  name            = "primary-data-pipeline"
#  project         = var.project_id
#  region          = var.region
#  service_account = "workflows-runner-sa@${var.project_id}.iam.gserviceaccount.com"
#  source_contents = file("${path.module}/../../primary-data-pipeline.yaml")
#}

#module "workflow_track2" {
#  source          = "../../modules/workflow"
#  name            = "secondary-data-pipeline"
#  project         = var.project_id
#  region          = var.region
#  service_account = "workflows-runner-sa@${var.project_id}.iam.gserviceaccount.com"
#  source_contents = file("${path.module}/../../secondary-data-pipeline.yaml")
#}

module "trigger_track1" {
  source                  = "../../modules/eventarc_trigger"
  name                    = "raw-to-primary-pipeline"
  project                 = var.project_id
  location                = var.region
  event_data_content_type = "application/json"
  service_account         = "eventarc-trigger-sa@${var.project_id}.iam.gserviceaccount.com"
  workflow                = "projects/${var.project_id}/locations/${var.region}/workflows/primary-data-pipeline"
  bucket_name             = "raw-data-landing-dev"
}

module "trigger_track2" {
  source                  = "../../modules/eventarc_trigger"
  name                    = "raw-to-secondary-pipeline"
  project                 = var.project_id
  location                = var.region
  event_data_content_type = "application/json"
  service_account         = "eventarc-trigger-sa@${var.project_id}.iam.gserviceaccount.com"
  workflow                = "projects/${var.project_id}/locations/${var.region}/workflows/secondary-data-pipeline"
  bucket_name             = "raw-data-landing-dev"
}


module "sa_workflows_runner" {
  source       = "../../modules/service_account"
  account_id   = "workflows-runner-sa"
  project      = var.project_id
  display_name = "workflows-runner-sa"
  description  = "Used by Workflows to load data into BigQuery and run SQL transformations"
}

module "sa_eventarc_trigger" {
  source       = "../../modules/service_account"
  account_id   = "eventarc-trigger-sa"
  project      = var.project_id
  display_name = "eventarc-trigger-sa"
  description  = "Used by Eventarc to trigger Workflow executions when files land in GCS"
}

module "iam_workflows_runner_bigquery_data_editor" {
  source  = "../../modules/project_iam_member"
  project = var.project_id
  role    = "roles/bigquery.dataEditor"
  member  = "serviceAccount:workflows-runner-sa@${var.project_id}.iam.gserviceaccount.com"
}

module "iam_workflows_runner_bigquery_job_user" {
  source  = "../../modules/project_iam_member"
  project = var.project_id
  role    = "roles/bigquery.jobUser"
  member  = "serviceAccount:workflows-runner-sa@${var.project_id}.iam.gserviceaccount.com"
}

module "iam_workflows_runner_storage_object_viewer" {
  source  = "../../modules/project_iam_member"
  project = var.project_id
  role    = "roles/storage.objectViewer"
  member  = "serviceAccount:workflows-runner-sa@${var.project_id}.iam.gserviceaccount.com"
}

module "iam_eventarc_trigger_event_receiver" {
  source  = "../../modules/project_iam_member"
  project = var.project_id
  role    = "roles/eventarc.eventReceiver"
  member  = "serviceAccount:eventarc-trigger-sa@${var.project_id}.iam.gserviceaccount.com"
}

module "iam_eventarc_trigger_storage_admin" {
  source  = "../../modules/project_iam_member"
  project = var.project_id
  role    = "roles/storage.admin"
  member  = "serviceAccount:eventarc-trigger-sa@${var.project_id}.iam.gserviceaccount.com"
}

module "iam_eventarc_trigger_workflows_invoker" {
  source  = "../../modules/project_iam_member"
  project = var.project_id
  role    = "roles/workflows.invoker"
  member  = "serviceAccount:eventarc-trigger-sa@${var.project_id}.iam.gserviceaccount.com"
}