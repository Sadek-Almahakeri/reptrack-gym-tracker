
# ----------------------------------------
# Azure deployment outputs
# ----------------------------------------

output "resource_group_name" {
  description = "Name of the Azure resource group."
  value       = azurerm_resource_group.rg.name
}

output "web_app_name" {
  description = "Name of the RepTrack Azure web app."
  value       = azurerm_linux_web_app.app.name
}

output "web_app_url" {
  description = "Public URL of the RepTrack web app."
  value       = "https://${azurerm_linux_web_app.app.default_hostname}"
}

output "storage_account_name" {
  description = "Name of the Azure storage account."
  value       = azurerm_storage_account.st.name
}

output "application_insights_name" {
  description = "Name of the monitoring resource."
  value       = azurerm_application_insights.appi.name
}
