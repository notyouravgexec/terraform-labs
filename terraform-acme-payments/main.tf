module "acme_networking" {
    source = "./modules/networking/acme_vpc"
    aws_region = var.aws_region
    environment = var.environment
    vpc_cidr = var.vpc_cidr
    public_subnet_cidrs = var.public_subnet_cidrs
    availability_zones = var.availability_zones

}