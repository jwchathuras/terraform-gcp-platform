resource "google_service_account" "platform" {
  account_id   = var.service_account_id
  display_name = "Platform automation service account"
  project      = var.project_id
}

resource "google_project_iam_member" "roles" {
  for_each = toset(var.service_account_roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.platform.email}"
}
