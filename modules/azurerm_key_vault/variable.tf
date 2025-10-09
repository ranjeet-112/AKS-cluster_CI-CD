variable "kv_name" {
  description = "The name of the Key Vault. Changing this forces a new resource to be created."
  type        = string
  
}
variable "location" {
  description = "The Azure Region where the Key Vault should exist. Changing this forces a new resource to be created."
  type        = string
  
}
variable "resource_group_name" {
  description = "The name of the resource group in which to create the Key Vault."
  type        = string
}
variable "tags" {}