# terraform/primitives/compliant-s3/outputs.tf
output "bucket_arn" {
  value = aws_s3_bucket.primary.arn
}

output "bucket_name" {
  value = aws_s3_bucket.primary.id
}

output "log_bucket_arn" {
  value = aws_s3_bucket.log.arn
}