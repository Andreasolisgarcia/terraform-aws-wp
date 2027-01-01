variable "ec2_id" {
  description = "ID of ec2 instance for wp server"
  type        = string
}

variable "ec2_az" {
  description = "AZ of ec2 instance for wp server"
  type        = string
}

variable "size" {
  description = "volume size"
  type        = number
  default     = 10
}
