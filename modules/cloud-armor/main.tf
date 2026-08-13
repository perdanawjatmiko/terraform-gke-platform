resource "google_compute_security_policy" "this" {
  project     = var.project_id
  name        = var.name
  description = var.description

  rule {
    action      = "allow"
    priority    = 2147483647
    description = "Default allow. Application-specific deny and rate limits are configured separately."

    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["*"]
      }
    }
  }

  dynamic "rule" {
    for_each = var.preconfigured_waf_rules
    content {
      action      = rule.value.action
      priority    = rule.value.priority
      description = rule.value.description

      match {
        expr {
          expression = "evaluatePreconfiguredWaf('${rule.value.rule_set}', {'sensitivity': ${rule.value.sensitivity}})"
        }
      }
    }
  }

  dynamic "rule" {
    for_each = var.ip_rules
    content {
      action      = rule.value.action
      priority    = rule.value.priority
      description = rule.value.description

      match {
        versioned_expr = "SRC_IPS_V1"
        config {
          src_ip_ranges = rule.value.src_ip_ranges
        }
      }
    }
  }

  dynamic "rule" {
    for_each = var.rate_limit_rules
    content {
      action      = "rate_based_ban"
      priority    = rule.value.priority
      description = rule.value.description

      match {
        versioned_expr = "SRC_IPS_V1"
        config {
          src_ip_ranges = rule.value.src_ip_ranges
        }
      }
      rate_limit_options {
        conform_action = "allow"
        exceed_action  = "deny(429)"
        enforce_on_key = "IP"

        rate_limit_threshold {
          count        = rule.value.count
          interval_sec = rule.value.interval_sec
        }
        ban_duration_sec = rule.value.ban_duration_sec
      }
    }
  }
}
