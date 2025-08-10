
resource "google_compute_subnetwork" "vmgonet1" {
  name                     = "vmgonet1"
  ip_cidr_range            = "10.99.10.0/24"
  region                   = "us-central1"
  network                  = google_compute_network.vmgo.id
  private_ip_google_access = true
}






resource "google_compute_subnetwork" "vmgonet3" {
  name                     = "vmgonet3"
  ip_cidr_range            = "10.99.12.0/24"
  region                   = "southamerica-east1"
  network                  = google_compute_network.vmgo.id
  private_ip_google_access = true
}






resource "google_compute_subnetwork" "vmgonet5" {
  name                     = "vmgonet5"
  ip_cidr_range            = "10.99.14.0/24"
  region                   = "africa-south1"
  network                  = google_compute_network.vmgo.id
  private_ip_google_access = true
}