module "network" {
  source   = "../../modules/network"
  name     = "secure-k8s-dev"
  region   = var.region
  ip_range = var.vpc_ip_range
}

module "doks" {
  source     = "../../modules/doks-cluster"
  name       = "secure-k8s-dev"
  region     = var.region
  vpc_id     = module.network.vpc_id
  node_size  = var.node_size
  node_count = var.node_count
}
