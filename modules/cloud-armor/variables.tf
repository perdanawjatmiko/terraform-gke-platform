variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "name" {
  description = "Cloud Armor policy name."
  type        = string
}
variable "description" {
  description = "Policy description."
  type        = string
  default     = "Baseline Cloud Armor policy for GKE ingress and Gateway backends."
}
variable "preconfigured_waf_rules" {
  description = "Preconfigured WAF rules."
  type = list(object({
    priority    = number
    action      = string
    rule_set    = string
    sensitivity = number
    description = string
  }))
  default = [
    { priority = 1000, action = "deny(403)", rule_set = "xss-v33-stable", sensitivity = 1, description = "Block baseline XSS attacks" },
    { priority = 1010, action = "deny(403)", rule_set = "sqli-v33-stable", sensitivity = 1, description = "Block baseline SQL injection attacks"
  }]
}
variable "ip_rules" {
  description = "IP allow or deny rules."
  type = list(object({
    priority      = number
    action        = string
    src_ip_ranges = list(string)
    description   = string
  }))
  default = []
}
variable "rate_limit_rules" {
  description = "Rate limiting rules."
  type = list(object({
    priority         = number
    src_ip_ranges    = list(string)
    count            = number
    interval_sec     = number
    ban_duration_sec = number
    description      = string
  }))
  default = []
}
