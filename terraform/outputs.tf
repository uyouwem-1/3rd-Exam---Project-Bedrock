output "region" {
  value = var.aws_region
}

output "cluster_name" {
  value = aws_eks_cluster.bedrock.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.bedrock.endpoint
}

output "vpc_id" {
  value = aws_vpc.bedrock.id
}

output "ecr_repository_prefix" {
  value = ".dkr.ecr..amazonaws.com/project-bedrock"
}

output "redis_endpoint" {
  value = aws_elasticache_cluster.bedrock_cart_redis.cache_nodes[0].address
}

output "redis_secret_name" {
  value = aws_secretsmanager_secret.cart_redis.name
}

output "github_actions_role_arn" {
  value = aws_iam_role.bedrock_github_actions.arn
}