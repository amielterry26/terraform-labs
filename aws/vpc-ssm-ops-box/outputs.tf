output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "instance_id" {
  value = aws_instance.ops.id
}

output "instance_public_ip" {
  value = aws_instance.ops.public_ip
}

output "ssm_hint" {
  value = "Use AWS SSM Session Manager to connect (no inbound SSH required)."
}