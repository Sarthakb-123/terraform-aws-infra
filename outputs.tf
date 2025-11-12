output "instance_public_ip" {
  description = "Public IP of EC2 instance"
  value       = aws_instance.main_ec2.public_ip
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main_vpc.id
}
