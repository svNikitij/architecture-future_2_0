# Variables for Yandex Cloud configuration

variable "yc_token" {
  type = string
}

variable "cloud_id" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["10.10.0.0/24"]
}

# PostgreSQL variables

variable "pg_version" {
  description = "PostgreSQL version"
  type        = number
  default     = 15
}

variable "pg_disk_size" {
  description = "Disk size in GB"
  type        = number
  default     = 20
}

variable "pg_disk_type" {
  description = "Disk type"
  type        = string
  default     = "network-ssd"
}

variable "pg_cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "pg_memory" {
  description = "RAM in GB"
  type        = number
  default     = 4
}

variable "pg_database_name" {
  description = "Initial database name"
  type        = string
  default     = "postgresdb1"
}

variable "pg_user" {
  description = "PostgreSQL admin username"
  type        = string
  default     = "puser"
}

variable "pg_password" {
  description = "PostgreSQL admin password"
  type        = string
  sensitive   = true
}

# MongoDB variables

variable "mongo_version" {
  type    = string
  default = "8.0"
}

variable "mongo_db_name" {
  type = string
  default = "mongodb1"
}

variable "mongo_username" {
  type = string
  default = "mongouuser"
}

variable "mongo_password" {
  type = string
}

variable "mongo_disk_size" {
  description = "Disk size in GB"
  type        = number
  default     = 20
}

variable "mongo_disk_type" {
  description = "Disk type"
  type        = string
  default     = "network-ssd"
}

# S3 Bucket variables

variable "s3_bucket_name" {
  description = "Имя S3 бакета"
  type        = string
  default = "cloud-datalake-bucket"
}

variable "s3_bucket_size" {
  description = "Максимальный размер бакета в байтах (0 = без лимита)"
  type        = number
  default     = 50000000000
}

# MS SQL variables
variable "sqlserver_db_name" {
  description = "Initial MS SQL database name"
  type        = string
  default     = "sqldb1"
}
variable "sqlserver_user" {
  description = "MS SQL admin username"
  type        = string
  default     = "sqluser"
}
variable "sqlserver_password" {
  description = "MS SQL admin password"
  type        = string
  sensitive   = true
  
}
variable "sqlserver_disk_size" {
  description = "Disk size in GB"
  type        = number
  default     = 100
}
variable "sqlserver_disk_type" {
  description = "Disk type"
  type        = string
  default     = "network-ssd"
}

# VM variables
variable "vm_image_id" {
  description = "ID of the VM image to use"
  type        = string
  default     = "fd8500b61gv8mj86b0ns"
}
variable "vm_size" {
  description = "VM boot disk size in GB"
  type        = number
  default     = 100
  
}
variable "vm_disk_type" {
  description = "VM boot disk type"
  type        = string
  default     = "network-ssd"
  
}
