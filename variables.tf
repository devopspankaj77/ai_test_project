variable "environments" {
  description = "A map of environments to deploy"
  type        = any
}

variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "central india"
}
