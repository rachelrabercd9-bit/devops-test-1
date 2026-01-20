
output "vpc_id" { value = module.network.vpc_id }
output "eks_cluster_name" { value = module.eks.cluster_name }
output "s3_bucket_name" { value = module.s3.bucket_name }
