variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "labels" {
  description = "Labels."
  type        = map(string)
  default     = {}
}
variable "notification_channels" {
  description = "Email notification channels. Keep empty until real recipients are approved."
  type = map(object({
    display_name  = string
    email_address = string
  }))
  default = {}
}
variable "alert_policies" {
  description = "Monitoring alert policies."
  type = map(object({
    display_name       = string
    enabled            = bool
    filter             = string
    duration           = string
    comparison         = string
    threshold_value    = number
    alignment_period   = string
    per_series_aligner = string
  }))
  default = {}
}
