# Azure Function App Deployment Using Terraform and Floci AZ

## Overview

This project demonstrates how to deploy a Python Azure Function App with an HTTP trigger using Terraform and the Floci Azure emulator.

The project covers infrastructure provisioning, Function App creation, Python function deployment and HTTP endpoint testing.

**Important:** This is a local emulator learning project. It is not a deployment to a real Azure subscription.

## Architecture

- Terraform – Infrastructure and deployment orchestration
- Floci AZ – Local Azure resource emulator
- Python 3.12 – Azure Functions runtime
- HTTP Trigger – Function endpoint
- Docker Desktop – Runs Floci AZ

## Project Structure

```text
azure-function-app-terraform-floci/
│
├── README.md
├── .gitignore
├── azure.tf
├── variables.tf
├── outputs.tf
├── .terraform.lock.hcl
│
└── function-code/
    ├── host.json
    ├── function_app.py
    └── requirements.txt
```

## Prerequisites

- Windows 10/11
- PowerShell
- Docker Desktop with WSL2
- Floci AZ
- Terraform CLI
- Python knowledge (basic)

## Infrastructure

The lab includes:

| Resource | Name |
|---|---|
| Resource Group | rg-floci-function |
| Virtual Network | vnet-function-lab |
| Subnet | snet-function-integration |
| Network Security Group | nsg-function-lab |
| Function App | my-python-function |
| Function | hello |

## Python HTTP Function

The function accepts a name through an HTTP query parameter and returns a greeting.

Example:

```python
import azure.functions as func

app = func.FunctionApp(
    http_auth_level=func.AuthLevel.ANONYMOUS
)

@app.route(
    route="hello",
    methods=["GET", "POST"]
)
def hello(req: func.HttpRequest) -> func.HttpResponse:

    name = req.params.get("name") or "World"

    return func.HttpResponse(
        f"Hello {name}! Your Azure Function is running.",
        status_code=200
    )
```

## Deployment

Initialise Terraform:

```powershell
terraform init
```

Format Terraform files:

```powershell
terraform fmt -recursive
```

Validate configuration:

```powershell
terraform validate
```

Review deployment:

```powershell
terraform plan
```

Deploy:

```powershell
terraform apply
```

## Test the Function

```powershell
Invoke-RestMethod `
  -Uri "http://localhost:4577/devstoreaccount1-functions/api/my-python-function/hello?name=Madhu"
```

Expected response:

```text
Hello Madhu! Your Azure Function is running.
```

## Technologies Used

- Terraform
- Microsoft Azure Functions programming model
- Python
- Docker
- Floci AZ
- PowerShell

## Learning Objectives

1. Understand Terraform infrastructure provisioning.
2. Learn Azure networking concepts.
3. Understand Azure Function Apps and HTTP triggers.
4. Package and deploy Python Functions.
5. Automate deployment using Terraform.
6. Test serverless applications locally.

## Limitations

This project uses Floci AZ rather than a real Azure subscription.

The Function App creation and code deployment are orchestrated through Terraform local-exec provisioners calling Floci's Functions management API.

A successful local deployment does not establish that real Azure Flex Consumption hosting, Azure VNet integration, or all Azure networking resources have been provisioned.

For production Azure deployment, adapt the configuration to use supported native AzureRM resources.

## Author

Terraform | Azure Functions | Python | Infrastructure as Code
