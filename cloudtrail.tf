# Pegar a identidade da sua conta AWS (necessário para a segurança do S3)
data "aws_caller_identity" "current" {}

# 1. O Cofre: Criar o Bucket S3 para guardar os logs
resource "aws_s3_bucket" "trail_logs" {
  bucket_prefix = "logs-auditoria-devsecops-"
  force_destroy = true # Isso ajuda muito na hora de limpar tudo com o 'destroy'
}

# 2. A Chave do Cofre: Dar permissão estrita para o CloudTrail salvar arquivos lá dentro
resource "aws_s3_bucket_policy" "trail_logs_policy" {
  bucket = aws_s3_bucket.trail_logs.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AWSCloudTrailAclCheck"
        Effect = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action   = "s3:GetBucketAcl"
        Resource = aws_s3_bucket.trail_logs.arn
      },
      {
        Sid    = "AWSCloudTrailWrite"
        Effect = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.trail_logs.arn}/auditoria/AWSLogs/${data.aws_caller_identity.current.account_id}/*"
        Condition = {
          StringEquals = { "s3:x-amz-acl" = "bucket-owner-full-control" }
        }
      }
    ]
  })
}

# 3. A Câmera: Ligar o CloudTrail
resource "aws_cloudtrail" "main_trail" {
  name                          = "auditoria-conta-aws"
  s3_bucket_name                = aws_s3_bucket.trail_logs.id
  s3_key_prefix                 = "auditoria"
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true # Proteção contra adulteração de logs (Anti-hacker)

  depends_on = [aws_s3_bucket_policy.trail_logs_policy]
}