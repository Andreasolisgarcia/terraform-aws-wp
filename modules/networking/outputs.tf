output "sn_web_id" {
  description = "ID of the public web subnet"
  value       = aws_subnet.web_a.id
}

output "sn_db_ids" {
  description = "IDs of the private db subnets"
  value       = [aws_subnet.db_a.id, aws_subnet.db_b.id]
}

output "sg_web_id" {
  description = "ID of the sg of wp servers"
  value       = aws_security_group.web.id
}

output "sg_db_id" {
  description = "ID of the sg for dbs"
  value       = aws_security_group.db.id
}
