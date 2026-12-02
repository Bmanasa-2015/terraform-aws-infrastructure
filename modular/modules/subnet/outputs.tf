output "subnet_id" {
  description = "ID of the created subnet"
  value       = aws_subnet.this.id
}

output "subnet_arn" {
  description = "ARN of the created subnet"
  value       = aws_subnet.this.arn
}

output "availability_zone" {
  description = "Availability zone of the subnet"
  value       = aws_subnet.this.availability_zone
}