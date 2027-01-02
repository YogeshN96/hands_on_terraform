variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}

variable "env" {
  type = string
  default = ""
}

variable "should_create_bucket_policy" {
  description = "Whether to create a bucket policy"
  type = bool
  default = false
}

variable "policy_folder" {
  description = "Folder containing the bucket policy JSON file"
  type        = string
  default     = null
}

variable "block_public_acls" {
  description = "Whether to block public ACLs"
  type        = bool
  default     = true
}

variable "block_public_policy" {
  description = "Whether to block public bucket policies"
  type        = bool
  default     = true
}

variable "ignore_public_acls" {
  description = "Whether to ignore public ACLs"
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  description = "Whether to restrict public buckets"
  type        = bool
  default     = true
}

variable "has_access_for_macie" {
  description = "Whether the bucket has access for Macie"
  type        = bool
  default     = false
}

variable "object_ownership" {
  description = "The object ownership setting for the S3 bucket"
  type        = string
  default     = "BucketOwnerEnforced"
}

variable "acl" {
  description = "The canned ACL to apply to the S3 bucket"
  type        = string
  default     = "private"
}

variable "versioning_status" {
  description = "The versioning status for the S3 bucket"
  type        = string
  default     = "Enabled"
}