output "vpc_id" { value = module.vpc.vpc_id }
output "public_subnets" { value = module.vpc.public_subnet_ids }
output "bucket_name" { value = module.s3_bucket.bucket_name }
