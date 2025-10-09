variable "cluster_name" {
  description = "The name of the AKS cluster."
  type        = string
  
}
variable "location" {
  description = "The Azure region where the AKS cluster will be created."
  type        = string
}
variable "resource_group_name" {
  description = "The name of the resource group in which to create the AKS cluster."
  type        = string
}
variable "dns_prefix" {
  description = "The DNS prefix to use with the AKS cluster."
  type        = string
}
variable "node_count" {}
variable "vm_size" {
  description = "The size of the Virtual Machine for AKS nodes."
  type        = string
  default     = "Standard_DS2_v2"
}
variable "tags" {}