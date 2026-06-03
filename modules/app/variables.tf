variable "project_name" {
  description = "Project name prefix."
  type        = string
  default     = "class-manager"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "prod"
}

variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention in days."
  type        = number
  default     = 7
}

variable "lambda_memory_size" {
  description = "Memory size for the API Lambda."
  type        = number
  default     = 256
}

variable "lambda_timeout" {
  description = "Timeout for the API Lambda."
  type        = number
  default     = 10
}

