output "VPC_ID" {
  value = aws_vpc.main.id
}

output "VPC_PRIVATE_CIDR" {
  value = var.VPC_PRIVATE_CIDR
}

output "VPC_PUBLIC_CIDR" {
  value = var.VPC_PUBLIC_CIDR
}

output "PRIVATE_SUBNET_CIDRS" {
  value = var.PRIVATE_SUBNET_CIDRS
}

output "PUBLIC_SUBNET_CIDRS" {
  value = var.PUBLIC_SUBNET_CIDRS
}

output "DEFAULT_VPC_ID" {
  value = var.DEFAULT_VPC_ID
}

output "DEFAULT_VPC_CIDR" {
  value = var.DEFAULT_VPC_CIDR
}
