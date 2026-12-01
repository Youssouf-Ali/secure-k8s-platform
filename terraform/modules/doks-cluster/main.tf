data "digitalocean_kubernetes_versions" "this" {
  version_prefix = var.k8s_version_prefix
}

resource "digitalocean_kubernetes_cluster" "this" {
  name     = var.name
  region   = var.region
  version  = data.digitalocean_kubernetes_versions.this.latest_version
  vpc_uuid = var.vpc_id

  # Applique automatiquement les correctifs de sécurité (patchs) pendant la fenêtre de maintenance
  auto_upgrade = true

  node_pool {
    name       = "${var.name}-default"
    size       = var.node_size
    node_count = var.node_count
  }
}
