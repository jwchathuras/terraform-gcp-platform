locals {
  base_labels = merge(
    {
      environment = var.environment
      managed_by  = "terraform"
      workload    = "platform"
    },
    var.labels
  )
}

resource "google_project_service" "enabled" {
  for_each = toset(var.enabled_apis)

  project                    = var.project_id
  service                    = each.key
  disable_on_destroy         = false
  disable_dependent_services = false
}

module "networking" {
  source = "./modules/networking"

  project_id   = var.project_id
  region       = var.region
  environment  = var.environment
  network_name = var.network_name
  subnets      = var.subnets
  labels       = local.base_labels
  depends_on   = [google_project_service.enabled]
}

module "iam" {
  source = "./modules/iam"

  project_id            = var.project_id
  environment           = var.environment
  service_account_id    = var.service_account_id
  service_account_roles = var.service_account_roles
  labels                = local.base_labels
  depends_on            = [google_project_service.enabled]
}

resource "google_storage_bucket" "artifacts" {
  name                        = lower("${var.project_id}-${var.environment}-artifacts")
  location                    = var.region
  force_destroy               = false
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  labels                      = local.base_labels

  versioning {
    enabled = true
  }

  depends_on = [google_project_service.enabled]
}
