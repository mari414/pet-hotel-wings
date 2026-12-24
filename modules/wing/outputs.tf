output "url" {
  value = azurerm_storage_account.wing.primary_web_endpoint
}

output "guests" {
  value = length(var.guests)
}
