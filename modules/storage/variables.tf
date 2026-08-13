variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "labels" {
  description = "Common labels."
  type        = map(string)
  default     = {}
}
variable "buckets" {
  description = "Storage bucket definitions."
  type = map(object({
    name                     = string
    location                 = string
    storage_class            = string
    versioning_enabled       = bool
    force_destroy            = bool
    retention_period_seconds = optional(number)
    lifecycle_age_days       = optional(number)
    labels                   = optional(map(string), {})
  }))
}
