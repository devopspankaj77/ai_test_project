locals {
  # Default environment configurations
  environments = merge({
    non-prod = {
      location                 = var.location
      vnet_address_space       = ["10.1.0.0/16"]
      aks_subnet_prefix        = ["10.1.0.0/24"]
      sku                      = "Standard"
      node_count               = 2
      vm_size                  = "Standard_DS2_v2"
      authorized_ip_ranges     = [] # Open or specific IPs
      admin_group_object_ids   = ["00000000-0000-0000-0000-000000000000"] # Replace with real ID
      tags                     = { Environment = "non-prod", Team = "Dev" }
    }
    prod = {
      location                 = var.location
      vnet_address_space       = ["10.2.0.0/16"]
      aks_subnet_prefix        = ["10.2.0.0/24"]
      sku                      = "Premium"
      node_count               = 3
      vm_size                  = "Standard_DS3_v2"
      authorized_ip_ranges     = ["203.0.113.0/24"] # Example corporate IP range
      admin_group_object_ids   = ["00000000-0000-0000-0000-000000000000"] # Replace with real ID
      tags                     = { Environment = "prod", Team = "Ops" }
    }
  }, var.environments)
}
