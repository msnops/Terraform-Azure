
output "resource_group_name" {
  value = azurerm_resource_group.rg_floci.name
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "function_subnet_name" {
  value = azurerm_subnet.function_subnet.name
}

output "function_subnet_id" {
  value = azurerm_subnet.function_subnet.id
}

output "nsg_id" {
  value = azurerm_network_security_group.nsg.id
}

output "function_app_name" {
  value = var.function_app_name
}

output "function_url" {
  value = "${var.floci_azure_endpoint}/api/${var.function_app_name}/hello"
}

output "aws_eks_clusters" {
  value = { for name, c in aws_eks_cluster.this : name => c.endpoint }
}