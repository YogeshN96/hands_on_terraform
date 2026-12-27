module "s3" {

  source = "../../resource-modules/s3"

  bucket_name = var.bucket_name

  tags = var.tags
}


module "lambda" {

  source = "../../resource-modules/aws-lambda"

  function_name = var.function_name

  filename = var.lambda_filename

  handler = var.lambda_handler

  runtime = var.lambda_runtime

  lambda_role_arn = var.lambda_role_arn

  tags = var.tags
}