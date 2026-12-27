variable "bucket_name" {
  type = string
}

variable "function_name" {
  type = string
}

variable "lambda_filename" {
  type = string
}

variable "lambda_handler" {
  type = string
}

variable "lambda_runtime" {
  type = string
}

variable "lambda_role_arn" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}