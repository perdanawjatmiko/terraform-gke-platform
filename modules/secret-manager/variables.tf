variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "secret_ids" {
  description = "Secret containers to create without secret values."
  type        = list(string)
}
variable "labels" {
  description = "Labels."
  type        = map(string)
  default     = {}
}