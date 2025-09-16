resource "google_compute_subnetwork" "tf_subnet" {
    name = var.subnet_name
    network = var.network_name
    region = var.region
    ip_cidr_range = var.subnet_ip
}
