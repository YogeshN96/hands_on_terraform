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
  default     = false
}

variable "block_public_policy" {
  description = "Whether to block public bucket policies"
  type        = bool
  default     = false
}

variable "ignore_public_acls" {
  description = "Whether to ignore public ACLs"
  type        = bool
  default     = false
}

variable "restrict_public_buckets" {
  description = "Whether to restrict public buckets"
  type        = bool
  default     = false
}

variable "has_access_for_macie" {
  description = "Whether the bucket has access for Macie"
  type        = bool
  default     = false
}