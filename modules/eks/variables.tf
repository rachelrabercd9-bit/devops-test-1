
variable "cluster_name" { type = string }
variable "vpc_id" { type = string }
variable "private_subnets" { type = list(string) }
variable "cluster_role_arn" {
  type = string
  default = "arn:aws:iam::123456789012:role/eks-cluster-role"
}
