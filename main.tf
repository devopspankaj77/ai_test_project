module "resource_group" {
  source   = "./modules/resource_group"
  for_each = local.environments

  resource_group_name = "rg-${each.key}-india"
  location            = each.value.location
  tags                = each.value.tags
}

module "network" {
  source   = "./modules/network"
  for_each = local.environments

  resource_group_name       = module.resource_group[each.key].name
  location                  = module.resource_group[each.key].location
  vnet_name                 = "vnet-${each.key}"
  address_space             = each.value.vnet_address_space
  aks_subnet_name           = "snet-aks"
  aks_subnet_address_prefix = each.value.aks_subnet_prefix
  tags                      = each.value.tags

  depends_on = [module.resource_group]
}

module "acr" {
  source   = "./modules/acr"
  for_each = local.environments

  acr_name            = "acr${each.key}pankaj001" # Unique name
  resource_group_name = module.resource_group[each.key].name
  location            = module.resource_group[each.key].location
  sku                 = each.value.sku
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "aks" {
  source   = "./modules/aks"
  for_each = local.environments

  cluster_name                    = "aks-${each.key}"
  resource_group_name             = module.resource_group[each.key].name
  location                        = module.resource_group[each.key].location
  dns_prefix                      = "aks-${each.key}"
  node_count                      = each.value.node_count
  vm_size                         = each.value.vm_size
  vnet_subnet_id                  = module.network[each.key].aks_subnet_id
  api_server_authorized_ip_ranges = each.value.authorized_ip_ranges
  admin_group_object_ids          = each.value.admin_group_object_ids
  acr_id                          = module.acr[each.key].id
  tags                            = each.value.tags

  depends_on = [module.network, module.acr]
}
