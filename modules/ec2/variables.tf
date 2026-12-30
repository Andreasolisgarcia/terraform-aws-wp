variable "sn_id" {
  description = "id of public sn web"
  type        = string
}

variable "sg_id" {
  description = "id of sg for wp server"
  type        = string
}

variable "instance_type" {
  description = "aws ec2 instance type"
  default     = "t3.micro"
  type        = string
}
