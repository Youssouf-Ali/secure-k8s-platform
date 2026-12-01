output "vpc_id" {
  description = "Identifiant du VPC de développement"
  value       = module.network.vpc_id
}

output "cluster_name" {
  description = "Nom du cluster"
  value       = module.doks.cluster_name
}

output "kubeconfig" {
  description = "Kubeconfig du cluster"
  value       = module.doks.kubeconfig
  sensitive   = true
}
