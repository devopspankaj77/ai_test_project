variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "location" {
  description = "The Azure region"
  type        = string
}

variable "vnet_name" {
  description = "The name of the virtual network"
  type        = string
}

variable "address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
}

variable "aks_subnet_name" {
  description = "The name of the AKS subnet"
  type        = string
}

variable "aks_subnet_address_prefix" {
  description = "The address prefix for the AKS subnet"
  type        = list(string)
}

variable "tags" {
  description = "A map of tags"
  type        = map(string)
  default     = {}
}
