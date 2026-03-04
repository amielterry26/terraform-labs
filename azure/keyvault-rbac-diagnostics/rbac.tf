data "azurerm_client_config" "current" {}

# Assign current user "Key Vault Secrets Officer" (demo role)
resource "azurerm_role_assignment" "kv_secrets_officer" {
  scope                = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}