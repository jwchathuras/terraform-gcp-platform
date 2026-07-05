output "network_self_link" {
  value = google_compute_network.vpc.self_link
}

output "subnets" {
  value = {
    for name, subnet in google_compute_subnetwork.subnets : name => subnet.self_link
  }
}
