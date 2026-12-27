output "lambda_arn" {

  description = "ARN of the Lambda function"

  value = {
    for name, lambda in aws_lambda_function.this :
    name => lambda.arn
  }

}

output "lambda_names" {

  description = "Names of the Lambda functions"

  value = {
    for name, lambda in aws_lambda_function.this :
    name => lambda.function_name
  }

}

output "lambda_zip_paths" {

  description = "Generated Lambda ZIP file paths"

  value = {
    for name, archive in data.archive_file.lambda :
    name => archive.output_path
  }

}