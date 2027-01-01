variable "sn_ids" {
  description = "IDS of private subnets"
  type        = list(string)
}

variable "sg_id" {
  description = "sg for dbs"
  type        = string
}

variable "db_name" {
  description = "db name"
  type        = string
}

variable "db_user" {
  description = "db user name"
  type        = string
}

variable "db_pwd" {
  description = "db password"
  sensitive   = true
  type        = string
}

variable "allocated_storage" {
  description = "Storage size of the database in GB"
  type        = number
  default     = 20
}

variable "instance_class" {
  description = "Instance class of the database"
  type        = string
  default     = "db.t3.micro"
}

variable "multi_az" {
  description = "Create a standby replica in a second AZ"
  type        = bool
  default     = true
}
