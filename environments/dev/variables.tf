variable "project_id" {
  type        = string
  description = "Target GCP project ID for the sanitized sample deployment."
  default     = "example-data-platform-dev"
}

variable "region" {
  type        = string
  description = "Primary region for event-driven resources."
  default     = "us-central1"
}
