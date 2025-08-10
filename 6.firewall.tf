# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall

# Direct SSH Access for Lizzo lovers
# For main VPC
resource "google_compute_firewall" "vmgo1ssh" {
  name    = "vmgo1ssh"
  network = google_compute_network.vmgo.name
  #direction = "INGRESS" (not needed as it is a default value- see API documentation)

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}


  resource "google_compute_firewall" "rdpvm1" {
      name    = "rdpvm1"
      network = google_compute_network.vmgo.name

      allow {
        protocol = "tcp"
        ports    = ["3389"]
      }

      source_ranges = ["0.0.0.0/0"] # Be cautious with 0.0.0.0/0 in production
    }

# Lizzo's ping FW rule
resource "google_compute_firewall" "vmgo1ping" {
  name    = "vmgo1ping"
  network = google_compute_network.vmgo.name

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]
  }





# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall

# Direct SSH Access for Lizzo lovers
# For main VPC
resource "google_compute_firewall" "vmgo2ssh" {
  name    = "vmgo2ssh"
  network = google_compute_network.vmgo.name
  #direction = "INGRESS" (not needed as it is a default value- see API documentation)

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}


resource "google_compute_firewall" "vmgo2webtraffic" {
  name    = "vmgo2webtraffic"
  network = google_compute_network.vmgo.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443","3389"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# Lizzo's ping FW rule
resource "google_compute_firewall" "vmgo2ping" {
  name    = "vmgo2ping"
  network = google_compute_network.vmgo.name

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]
}











# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall

# Direct SSH Access for Lizzo lovers
# For main VPC
resource "google_compute_firewall" "vmgo3ssh" {
  name    = "vmgo3ssh"
  network = google_compute_network.vmgo.name
  #direction = "INGRESS" (not needed as it is a default value- see API documentation)

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}


resource "google_compute_firewall" "vmgo3webtraffic" {
  name    = "vmgo3webtraffic"
  network = google_compute_network.vmgo.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# Lizzo's ping FW rule
resource "google_compute_firewall" "vmgo3ping" {
  name    = "vmgo3ping"
  network = google_compute_network.vmgo.name

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]
}