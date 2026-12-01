variable "region" {
  description = "Région DigitalOcean"
  type        = string
  default     = "fra1"
}

variable "vpc_ip_range" {
  description = "Plage d'adresses du VPC (CIDR)"
  type        = string
  default     = "10.10.0.0/16"
}

variable "node_size" {
  description = "Taille des nœuds de calcul"
  type        = string
  default     = "s-2vcpu-2gb"
}

variable "node_count" {
  description = "Nombre de nœuds de calcul"
  type        = number
  default     = 2
}
