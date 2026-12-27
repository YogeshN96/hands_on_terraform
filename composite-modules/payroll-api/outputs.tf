output "s3_bucket_arn" {
  value = module.s3.bucket_arn
}

output "lambda_arn" {
  value = module.lambda.lambda_arn
}