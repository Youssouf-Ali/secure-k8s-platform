variable "name" {
  description = "Nom du cluster"
  type        = string
}

variable "region" {
  description = "Région DigitalOcean"
  type        = string
}

variable "vpc_id" {
  description = "Identifiant du VPC dans lequel créer le cluster"
  type        = string
}

variable "k8s_version_prefix" {
  description = "Préfixe de version Kubernetes (null = dernière version disponible)"
  type        = string
  default     = null
}

variable "node_size" {
  description = "Taille des nœuds de calcul (slug DigitalOcean)"
  type        = string
  default     = "s-2vcpu-2gb"
}

variable "node_count" {
  description = "Nombre de nœuds de calcul"
  type        = number
  default     = 2

  validation {
    condition     = var.node_count >= 1 && var.node_count <= 3
    error_message = "node_count doit être compris entre 1 et 3 pour maîtriser les coûts."
  }
}
