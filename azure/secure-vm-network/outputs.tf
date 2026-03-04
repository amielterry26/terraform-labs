output "resource_group" {
  value = azurerm_resource_group.rg.name
}

output "public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "ssh_hint" {
  value = "ssh ${var.admin_username}@${azurerm_public_ip.pip.ip_address}"
}