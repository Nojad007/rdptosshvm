    resource "google_compute_instance" "practicevm1" {
      name         = "practicevm1"
      machine_type = "e2-medium" # Or your preferred machine type
      zone         = "us-central1-a" # Or your preferred zone

      boot_disk {
        initialize_params {
          image = "windows-server-2022-dc-v20250710" # Or your preferred Windows Server image
          size  = 50
        }
      }

      network_interface {
        subnetwork = google_compute_subnetwork.vmgonet1.name
        access_config { # To assign a public IP address
        }
      }
      metadata = {
        windows-startup-script-ps1 = <<-EOT
          # Optional: PowerShell script to run on startup
          # Example: Install features, configure settings, etc.
        EOT
      }
 # Use file() to get shell script for startup script argument
   metadata_startup_script = file("./startup.sh")
   }








    resource "google_compute_instance" "practicevm2" {
      name         = "practicevm2"
      machine_type = "e2-medium" # Or your preferred machine type
      zone         = "southamerica-east1-a" # Or your preferred zone

      boot_disk {
        initialize_params {
          image = "windows-server-2022-dc-v20250710" # Or your preferred Windows Server image
          size  = 50
        }
      }

      network_interface {
        subnetwork = google_compute_subnetwork.vmgonet3.name
        access_config { # To assign a public IP address
        }
      }
      metadata = {
        windows-startup-script-ps1 = <<-EOT
          # Optional: PowerShell script to run on startup
          # Example: Install features, configure settings, etc.
        EOT
      }
 # Use file() to get shell script for startup script argument
   metadata_startup_script = file("./startup.sh")
   }








resource "google_compute_instance" "joburgvm" {
  name         = "joburgvm"
  machine_type = "e2-medium"

# Zone argument required if default provider zone not set 
  zone         = "africa-south1-a"

# Create persistent disk set as boot disk from the following image
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

# Network configurations  
  network_interface {
    subnetwork = google_compute_subnetwork.vmgonet5.name
    access_config {
      // Ephemeral public IP 
    }
  }

# Use file() to get shell script for startup script argument
  metadata_startup_script = file("./startup.sh")

}