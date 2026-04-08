# GKE Cluster Module — Organization Approved

resource "google_container_cluster" "main" {
  name     = var.cluster_name
  location = var.zone
  project  = var.project_id

  initial_node_count       = var.node_count
  remove_default_node_pool = false

  node_config {
    machine_type = var.machine_type
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
    tags         = ["cobalt-migration"]
  }

  network_policy { enabled = true }
}
