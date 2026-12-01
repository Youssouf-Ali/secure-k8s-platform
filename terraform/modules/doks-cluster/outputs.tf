output "cluster_id" {
  description = "Identifiant du cluster"
  value       = digitalocean_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "Nom du cluster"
  value       = digitalocean_kubernetes_cluster.this.name
}

output "kubeconfig" {
  description = "Fichier kubeconfig (contient des identifiants)"
  value       = digitalocean_kubernetes_cluster.this.kube_config[0].raw_config
  sensitive   = true
}
