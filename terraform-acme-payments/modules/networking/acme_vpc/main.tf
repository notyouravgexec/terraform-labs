resource "aws_vpc" "acme_payments_vpc" {
    cidr_block = var.vpc_cidr

    tags = {
        Name = "acme-payments-vpc"
        Environment = var.environment
        Application = "acme-payments"
    }
}

resource "aws_internet_gateway" "acme_payments_igw" {
    vpc_id = aws_vpc.acme_payments_vpc.id

    tags = {
        Name = "acme-payments-igw"
        Environment = var.environment
        Application = "acme-payments"
    }
}

resource "aws_subnet" "acme_payments_public_subnet" {
    for_each = {
        for index, cidr in var.public_subnet_cidrs :
        index => cidr
    }

    vpc_id = aws_vpc.acme_payments_vpc.id
    cidr_block = each.value
    availability_zone = var.availability_zones[each.key]
    map_public_ip_on_launch = true

    tags = {
        Name = "acme-payments-public-subnet-${each.key + 1}"
        Environment = var.environment
        Application = "acme payments"
    }
}

resource "aws_route_table" "acme_payments_public_rt" {
    vpc_id = aws_vpc.acme_payments_vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.acme_payments_igw.id
    }

    tags = {
        Name = "acme-payments-public-rt"
        Environment = var.environment
        Application = "acme-payments"
    }
}

resource "aws_route_table_association" "acme_payments_public_rt_association" {
    for_each = aws_subnet.acme_payments_public_subnet
    subnet_id = each.value.id
    route_table_id = aws_route_table.acme_payments_public_rt.id
}