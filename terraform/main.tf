terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

resource "azurerm_service_plan" "plan" {
    name = "${var.app_name}-plan"
    resource_group_name = data.azurerm_resource_group.rg.name
    location = data.azurerm_resource_group.rg.location
    os_type = "Linux"
    sku_name = "S1"

    
    
}

resource "azurerm_linux_web_app" "app" {
  name = var.app_name
  resource_group_name = data.azurerm_resource_group.rg.name
  location = data.azurerm_resource_group.rg.location
  service_plan_id = azurerm_service_plan.plan.id

  site_config {
    application_stack {
    node_version = "18-lts"
  }
  app_command_line = "npm start"
  }

  app_settings = {
  SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
  ENABLE_ORYX_BUILD             = "true"
}
}

resource "azurerm_linux_web_app_slot" "staging" {
  name = "staging"
  app_service_id = azurerm_linux_web_app.app.id
   site_config {
    application_stack {
    node_version = "18-lts"
  }
  app_command_line = "npm start"
  }
  app_settings = {
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
  ENABLE_ORYX_BUILD             = "true"
  }
}