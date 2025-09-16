resource "google_compute_network" "tf_net" {
    name = var.vpc_name
    auto_create_subnetworks = false
  
}
