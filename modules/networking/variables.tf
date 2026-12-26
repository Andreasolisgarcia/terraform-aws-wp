variable "vpc_name" {
  description = "Name of the VPC shown in the AWS console"
  type        = string
  default     = "wp-vpc"
}

variable "vpc_cidr" {
  description = "IPV4 CIDR block of the VPC"
  type        = string
  default     = "10.16.0.0/21"
}

variable "web_a_name" {
  description = "public subnet name in AZ A"
  type        = string
  default     = "wp-sn-web-a"
}

variable "web_a_cidr" {
  description = "IPV4 CIDR for sn-web-A"
  type        = string
  default     = "10.16.0.0/24"
}


variable "web_a_ipv6_num" {
  description = "IPv6 subnet number of sn-web-A"
  type        = number
  default     = 0
}


variable "db_a_name" {
  description = "private subnet name of db in AZ A"
  default     = "wp-sn-db-a"
}

variable "db_a_cidr" {
  description = "IPV4 CIDR block of sn-db-A"
  type        = string
  default     = "10.16.2.0/24"
}

variable "db_b_name" {
  description = "private subnet name for db in AZ B"
  default     = "wp-sn-db-b"
}

variable "db_b_cidr" {
  description = "IPV4 CIDR block of sn-db-B"
  type        = string
  default     = "10.16.6.0/24"
}
