variable "environment" {
  description = "Environment name."
  type        = string
}
variable "labels" {
  description = "Labels."
  type        = map(string)
  default     = {}
}
variable "namespaces" {
  description = "Base namespaces."
  type = map(object({
    application = string
    team        = string
  }))
  default = {
    lms = { application = "lms", team = "application"
    }
    ebitda = { application = "ebitda", team = "application"
    }
    kms = { application = "kms", team = "application"
    }
    elasticsearch = { application = "elasticsearch", team = "platform"
    }
    qdrant = { application = "qdrant", team = "platform"
    }
    minio = { application = "minio", team = "platform"
    }
    monitoring = { application = "monitoring", team = "platform"
    }
  }
}
variable "workload_service_accounts" {
  description = "Kubernetes service accounts annotated for Workload Identity."
  type = map(object({
    name                         = string
    namespace                    = string
    google_service_account_email = string
  }))
  default = {}
}
variable "resource_quotas" {
  description = "Optional ResourceQuota hard limits per namespace."
  type        = map(map(string))
  default     = {}
}
