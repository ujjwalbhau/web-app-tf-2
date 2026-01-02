output "app_url" {
  value = azurerm_linux_web_app.app.default_hostname
}
output "app_ip_address" {
  value = azurerm_linux_web_app.app.outbound_ip_addresses
}

output "staging_slot_url" {
  value = azurerm_linux_web_app_slot.staging.default_hostname
}