terraform {
  required_version = ">= 1.13.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

module "vpc" {
  source             = "../../modules/vpc"
  name               = "${var.environment}-vpc"
  cidr               = var.vpc_cidr
  azs                = var.availability_zones
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  enable_nat_gateway = var.enable_nat_gateway
  tags               = local.common_tags
}

module "security_group" {
  source = "../../modules/security-group"
  name   = "${var.environment}-sg"
  vpc_id = module.vpc.vpc_id
  tags   = local.common_tags
}

module "s3_bucket" {
  source      = "../../modules/s3"
  bucket_name = "${var.environment}-${var.s3_bucket_name}"
  tags        = local.common_tags
}

module "kms_key" {
  source = "../../modules/kms"
  name   = "${var.environment}-key"
  tags   = local.common_tags
}

module "iam_role" {
  source                 = "../../modules/iam"
  name                   = "${var.environment}-role"
  assume_role_principals = ["ec2.amazonaws.com"]
  tags                   = local.common_tags
}
