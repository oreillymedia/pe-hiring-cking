data "google_compute_network" "vpc" {
  name = "default"
}

data "google_compute_subnetwork" "subnet" {
  name = "default"
}

resource "google_container_cluster" "primary" {
  provider = google-beta

  name     = "${var.project_id}-gke"
  location = var.region

  enable_l4_ilb_subsetting = true
  remove_default_node_pool = true
  initial_node_count       = 1

  network    = data.google_compute_network.vpc.name
  subnetwork = data.google_compute_subnetwork.subnet.name
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "np-default"
  location   = var.region
  cluster    = google_container_cluster.primary.name
  node_count = var.gke_num_nodes

  node_config {
    service_account = "kubernetes@${var.project_id}.iam.gserviceaccount.com"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]

    labels = {
      env = var.project_id
    }

    machine_type = "n1-standard-1"
    tags         = ["gke-node", "${var.project_id}-gke"]
    metadata = {
      disable-legacy-endpoints = "true"
    }
  }
}

import {
  id = "${var.project_id}/${var.region}/${var.project_id}-gke/np-preemptible"
  to = google_container_node_pool.primary_nodes
}

resource "google_sql_database_instance" "main" {
  name              = "main-instance"
  database_version  = "POSTGRES_15"
  region            = var.region

  settings {
    tier = "db-f1-micro"
  }
}

resource "google_sql_user" "users" {
  name = var.db_username
  instance = google_sql_database_instance.main.name
  password = var.db_passwd
}
