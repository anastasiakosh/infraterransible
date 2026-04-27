resource "google_compute_instance" "vm" {
  name 	       = var.name
  machine_type = var.machine_type
  zone 	       = "europe-west1-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  metadata_startup_script = file("${path.module}/startup.sh")
}
