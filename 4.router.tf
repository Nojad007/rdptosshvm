resource "google_compute_router" "vm1router" {
  name    = "vm1router"
  region  = "us-central1"
  network = google_compute_network.vmgo.id
}



resource "google_compute_router" "vm2router" {
  name    = "vm2router"
  region  = "southamerica-east1"
  network = google_compute_network.vmgo.id
}



resource "google_compute_router" "vm3router" {
  name    = "vm3router"
  region  = "africa-south1"
  network = google_compute_network.vmgo.id
}