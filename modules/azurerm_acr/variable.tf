
  variable "acr_name" {
    description = "The name of the Container Registry."
    type        = string
    
  }
    variable "resource_group_name" {
        description = "The name of the resource group in which to create the Container Registry."
        type        = string
    }
    variable "location" {
        description = "The Azure region where the Container Registry should be created."
        type        = string
    }
    variable "tags" {}
    