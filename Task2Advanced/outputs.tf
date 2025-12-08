output "vpc_id" {
  description = "ID созданной VPC"
  value       = aws_vpc.main.id
}

output "subnet_id" {
  description = "ID созданной подсети"
  value       = aws_subnet.main.id
}

output "vpc_cidr_block" {
  description = "CIDR блок VPC"
  value       = aws_vpc.main.cidr_block
}