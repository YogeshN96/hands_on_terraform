locals {

  lambda_functions = {
    helloworld = {
      function_name = var.function_name
      handler       = var.handler
      runtime       = var.runtime
    }
  }

  lambda_source_dirs = {
    for name, config in local.lambda_functions :
    name => "${path.module}/${name}"
  }

}


# Create ZIP files from Lambda source directories

data "archive_file" "lambda" {

  for_each = local.lambda_functions

  type = "zip"

  source_dir = local.lambda_source_dirs[each.key]

  output_path = "${path.module}/${each.key}.zip"

}


# Create AWS Lambda functions

resource "aws_lambda_function" "this" {

  for_each = local.lambda_functions

  function_name = each.value.function_name

  filename = data.archive_file.lambda[each.key].output_path

  source_code_hash = data.archive_file.lambda[each.key].output_base64sha256

  handler = each.value.handler

  runtime = each.value.runtime

  role = var.lambda_role_arn

  tags = var.tags

}