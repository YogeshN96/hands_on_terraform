locals {
  aws_account_id = data.aws_caller_identity.this.account_id
  aws_region     = data.aws_region.this.name
  env = var.env
  adp_landing_restricted_bucket_name = "adp-${var.env}-${local.aws_account_id}-${local.aws_region}-landing-restricted"
  module_tag = {
    "IaC_module_name" = "payroll-api"
  }
  tags = merge(var.tags, local.module_tag)
}

module "adp-landing-restricted-bucket" {
  source = "../../resource-modules/s3"
  bucket_name = local.adp_landing_restricted_bucket_name
  should_create_bucket_policy = true
  policy_folder = "adp-landing-restricted"
  tags = local.tags
  
}

module "s3" {

  source = "../../resource-modules/s3"

  bucket_name = var.bucket_name

  tags = var.tags

}


module "lambda" {

  source = "../../resource-modules/aws-lambda"

  function_name = var.function_name

  handler = var.lambda_handler

  runtime = var.lambda_runtime

  lambda_role_arn = var.lambda_role_arn

  tags = var.tags

}