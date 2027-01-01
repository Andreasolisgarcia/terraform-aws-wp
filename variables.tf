variable "cred_db_name" {
  description = "db name"
  type        = string
}

variable "cred_db_user" {
  description = "db user name"
  type        = string
}

variable "cred_db_pwd" {
  description = "db password"
  type        = string
  sensitive   = true
}
