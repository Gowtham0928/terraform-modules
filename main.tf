provider "google" {
    project = var.project_id
    region = var.region
  
}


module "vm_config" {
    source = "./gce"
    zone = var.zoner
    machine_type = var.machine_type
    image = var.image
    project_id = var.project_id
    region = var.region
    name = var.vm_name
    network = module.vpc_config.vpc
    depends_on = [ module.subnetwork_config,module.vpc_config ]
  
}

module "vpc_config" {
    source = "./vpc"
    vpc_name = var.vpc_name
  
}

module "subnetwork_config" {
    source = "./subnet"
    network_name = module.vpc_config.vpc
    subnet_ip = var.subnet_ip
    region = var.region
    subnet_name = var.subnet_name
    depends_on = [ module.vpc_config ]
    
  
}