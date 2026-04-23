variable "dataset_id" {
  type = string
}

variable "project" {
  type = string
}

variable "location" {
  type = string
}

variable "delete_contents_on_destroy" {
  type = bool
}

variable "is_case_insensitive" {
  type = bool
}

variable "max_time_travel_hours" {
  type = string
}

variable "owner_user" {
  type = string
}