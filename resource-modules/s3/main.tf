data "aws_caller_identity" "this" {}

locals {

  base_policy_content = var.should_create_bucket_policy ? file("./${var.policy_folder}/bucket_policy.json") : "{}"
  has_ssl_in_base_policy = can(regex("AllowSSLRequestsOnly", local.base_policy_content))
  should_add_default_ssl = !local.has_ssl_in_base_policy
}

resource "aws_s3_bucket" "bucket" {
  bucket = var.bucket_name

  tags = var.tags
}

resource  "aws_s3_bucket_public_access_block" "block_public_access" {
  bucket = aws_s3_bucket.bucket.id

  block_public_acls = var.block_public_acls
  block_public_policy = var.block_public_policy
  ignore_public_acls = var.ignore_public_acls
  restrict_public_buckets = var.restrict_public_buckets
  depends_on = [ aws_s3_bucket_policy.bucket_policy]
}

# Base policy from file

data "aws_iam_policy_document" "base_policy" {
  count = var.should_create_bucket_policy ? 1 : 0
  source_policy_documents = [file("./${var.policy_folder}/bucket_policy.json")]
}

#SSL-only deny statement 

data "aws_iam_policy_document" "deny_insecure_transport" {
  statement {
    sid = "DefaultAllowSSLRequestsOnly"
    effect = "Deny"
    principals {
      type = "*"
      identifiers = ["*"]
    }
    actions = ["s3:*"]
    resources = [
      "${aws_s3_bucket.bucket.arn}/*",
      aws_s3_bucket.bucket.arn
    ]
    condition {
      test = "Bool"
      variable = "aws:SecureTransport"
      values = ["false"]
    }
  }
}

data "aws_iam_policy_document" "combined_policy" {
  source_policy_documents = var.should_create_bucket_policy ? [data.aws_iam_policy_document.base_policy[0].json] : []
  override_policy_documents = concat(
    local.should_add_default_ssl ? [data.aws_iam_policy_document.deny_insecure_transport.json] : [],
    var.has_access_for_macie ? [] : [] 
    )
  }

resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.bucket.id
  policy = data.aws_iam_policy_document.combined_policy.json
}

resource "aws_s3_bucket_acl" "acl" { 
  count = var.object_ownership != "BucketOwnerEnforced" ? 1 : 0
  bucket = aws_s3_bucket.bucket.id
  acl = var.acl 
  depends_on = [
    aws_s3_bucket.bucket,
    aws_s3_bucket_ownership_controls.ownership_controls
  ]
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id
  versioning_configuration {
    status = var.versioning_status
  }
}

resource "aws_s3_bucket_ownership_controls" "owner_control" {
  bucket = aws_s3_bucket.bucket.id
  depends_on = [
    aws_s3_bucket_public_access_block.block_public_access
  ]
  rule {
    object_ownership = var.object_ownership
  }
}