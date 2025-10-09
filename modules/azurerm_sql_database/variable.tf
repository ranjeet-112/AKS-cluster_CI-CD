variable "sql_db_name" {
  description = "The name of the SQL Database"
  type        = string
  
}
variable "server_id" {
  description = "The ID of the SQL Server in which to create the database"
  type        = string
}
variable "max_size_gb" {
  description = "The maximum size of the database in GB"
  type        = number
  default     = 10
}   
variable "tags" {}