resource "aws_elasticache_subnet_group" "bedrock_cache_subnets" {
  name       = "bedrock-cache-subnets"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
}

resource "aws_security_group" "bedrock_cache_sg" {
  name        = "bedrock-cache-sg"
  description = "Allow Redis TCP 6379 from VPC CIDR only"
  vpc_id      = aws_vpc.bedrock.id

  ingress {
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_elasticache_cluster" "bedrock_cart_redis" {
  cluster_id                 = "bedrock-cart-redis"
  engine                     = "redis"
  node_type                  = "cache.t4g.micro"
  num_cache_nodes            = 1
  subnet_group_name          = aws_elasticache_subnet_group.bedrock_cache_subnets.name
  security_group_ids         = [aws_security_group.bedrock_cache_sg.id]
  transit_encryption_enabled = false
}