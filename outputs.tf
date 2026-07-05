output "network_self_link" {
  description = "The self link of the shared VPC network."
  value       = module.networking.network_self_link
}

output "subnets" {
  description = "Map of created subnet names to their self links."
  value       = module.networking.subnets
}

output "service_account_email" {
  description = "Email address of the platform automation service account."
  value       = module.iam.service_account_email
}

output "artifacts_bucket_name" {
  description = "Name of the artifact storage bucket."
  value       = google_storage_bucket.artifacts.name
}
