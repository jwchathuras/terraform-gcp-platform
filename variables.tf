variable "project_id" {
  description = "The GCP project ID where resources will be created."
  type        = string
}

variable "region" {
  description = "The default GCP region for regional resources."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The default GCP zone for zonal resources."
  type        = string
  default     = "us-central1-a"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["dev", "test", "stage", "prod"], lower(var.environment))
    error_message = "environment must be one of: dev, test, stage, prod."
  }
}

variable "network_name" {
  description = "The name of the shared VPC network."
  type        = string
  default     = "shared-vpc"
}

variable "subnets" {
  description = "List of subnets to create in the VPC."
  type = list(object({
    name          = string
    ip_cidr_range = string
    region        = string
    secondary_ip_range = list(object({
      range_name    = string
      ip_cidr_range = string
    }))
  }))
  default = [
    {
      name               = "private-subnet"
      ip_cidr_range      = "10.10.0.0/24"
      region             = "us-central1"
      secondary_ip_range = []
    }
  ]
}

variable "enabled_apis" {
  description = "List of Google APIs to enable for the project."
  type        = list(string)
  default = [
    "compute.googleapis.com",
    "iam.googleapis.com",
    "storage.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com"
  ]
}

variable "service_account_id" {
  description = "Service account ID for platform automation."
  type        = string
  default     = "platform-ops"
}

variable "service_account_roles" {
  description = "Roles assigned to the platform service account."
  type        = list(string)
  default = [
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
    "roles/storage.objectViewer"
  ]
}

variable "labels" {
  description = "Additional labels applied to all resources."
  type        = map(string)
  default     = {}
}
