variable "name" {
  type = string
}

variable "project" {
  type = string
}

variable "location" {
  type = string
}

variable "storage_class" {
  type = string
}

variable "public_access_prevention" {
  type = string
}

variable "uniform_bucket_level_access" {
  type = bool
}

variable "force_destroy" {
  type = bool
}

variable "requester_pays" {
  type = bool
}

variable "default_event_based_hold" {
  type = bool
}

variable "enable_object_retention" {
  type = bool
}