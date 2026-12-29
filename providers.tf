terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "azurerm" {
  features {}

  use_cli = false

  environment   = "stack"
  metadata_host = "localhost:4577"

  subscription_id = "00000000-0000-0000-0000-000000000001"
  tenant_id       = "00000000-0000-0000-0000-000000000002"

  client_id     = "11111111-1111-1111-1111-111111111111"
  client_secret = "floci-az-dev-secret"
}


provider "aws" {
  region     = "us-east-1"
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = var.floci_aws_endpoint
    eks = var.floci_aws_endpoint
    iam = var.floci_aws_endpoint
    sts = var.floci_aws_endpoint
    ecr = var.floci_aws_endpoint
  }
}