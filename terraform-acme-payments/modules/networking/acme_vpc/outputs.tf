output "acme_vpc_id" {
    value = aws_vpc.acme_payments_vpc.id
}

output "acme_public_subnet_ids" {
    value = values(aws_subnet.acme_payments_public_subnet)[*].id
}