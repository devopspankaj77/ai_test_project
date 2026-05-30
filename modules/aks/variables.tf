variable "cluster_name" {
  description = "The name of the AKS cluster"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "location" {
  description = "The Azure region"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the cluster"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.29"
}

variable "node_count" {
  description = "Number of nodes in the default node pool"
  type        = number
  default     = 3
}

variable "vm_size" {
  description = "Size of the virtual machines in the default node pool"
  type        = string
  default     = "Standard_DS2_v2"
}

variable "vnet_subnet_id" {
  description = "The ID of the subnet where the AKS cluster will be deployed"
  type        = string
}

variable "api_server_authorized_ip_ranges" {
  description = "The IP ranges authorized to access the API server"
  type        = list(string)
  default     = []
}

variable "acr_id" {
  description = "The ID of the Azure Container Registry to pull images from"
  type        = string
}

variable "admin_group_object_ids" {
  description = "A list of Object IDs of Azure Active Directory Groups which should have Admin Role on the Cluster."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "A map of tags"
  type        = map(string)
  default     = {}
}
