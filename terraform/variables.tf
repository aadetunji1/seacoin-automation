variable "ssh_public_key" {
  description = "SSH public key for azureuser"
  type        = string
}

variable "pg_admin_password" {
  description = "PostgreSQL admin password for pg-seacoin"
  type        = string
  sensitive   = true
}
