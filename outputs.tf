output "aks_ids" {
  value = { for k, v in module.aks : k => v.id }
}

output "acr_login_servers" {
  value = { for k, v in module.acr : k => v.login_server }
}
