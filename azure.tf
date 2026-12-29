locals {
  functions_base = "${var.floci_azure_endpoint}/devstoreaccount1-functions"
}

resource "azurerm_resource_group" "rg_floci" {
  name     = "rg-floci-function"
  location = "uksouth"
}

# 1. Virtual Network
resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-function-lab"
  location            = azurerm_resource_group.rg_floci.location
  resource_group_name = azurerm_resource_group.rg_floci.name

  address_space = ["10.20.0.0/16"]
}

# 2. Function App integration subnet
resource "azurerm_subnet" "function_subnet" {
  name                 = "snet-function-integration"
  resource_group_name  = azurerm_resource_group.rg_floci.name
  virtual_network_name = azurerm_virtual_network.vnet.name

  address_prefixes = ["10.20.1.0/26"]

  delegation {
    name = "function-delegation"

    service_delegation {
      name = "Microsoft.Web/serverFarms"

      actions = [
        "Microsoft.Network/virtualNetworks/subnets/action"
      ]
    }
  }
}

# 3. Network Security Group
resource "azurerm_network_security_group" "nsg" {
  name                = "nsg-function-lab"
  location            = azurerm_resource_group.rg_floci.location
  resource_group_name = azurerm_resource_group.rg_floci.name

  tags = {
    environment = "lab"
    purpose     = "function-app"
  }
}

# 4. Associate NSG with integration subnet
resource "azurerm_subnet_network_security_group_association" "nsg_association" {
  subnet_id                 = azurerm_subnet.function_subnet.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}


# Create Function App through Floci Functions API
resource "terraform_data" "function_app" {

  triggers_replace = [
    var.function_app_name,
    var.runtime_version
  ]

  provisioner "local-exec" {
    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT
      $body = @{
        runtime = "python"
        linuxFxVersion = "${var.runtime_version}"
      } | ConvertTo-Json

      Invoke-RestMethod `
        -Method Put `
        -Uri "${local.functions_base}/admin/apps/${var.function_app_name}" `
        -ContentType "application/json" `
        -Body $body
    EOT
  }
}

# Deploy function ZIP
resource "terraform_data" "function_deployment" {

  depends_on = [
    terraform_data.function_app
  ]

  triggers_replace = [
    data.archive_file.function_package.output_base64sha256
  ]

  provisioner "local-exec" {
    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT
      $zipBytes = [System.IO.File]::ReadAllBytes("${data.archive_file.function_package.output_path}")
      $zipBase64 = [Convert]::ToBase64String($zipBytes)

      $body = @{
        handler = "function_app.py"
        timeoutSeconds = 60
        zipBase64 = $zipBase64
      } | ConvertTo-Json -Depth 5

      Invoke-RestMethod `
        -Method Put `
        -Uri "${local.functions_base}/admin/apps/${var.function_app_name}/functions/hello" `
        -ContentType "application/json" `
        -Body $body
    EOT
  }
}
