output "ec2_wp_id" {
  description = "ID of wp instance"
  value       = aws_instance.wp.id
}

output "ec2_wp_az" {
  description = "AZ of wp instance"
  value       = aws_instance.wp.availability_zone
}
