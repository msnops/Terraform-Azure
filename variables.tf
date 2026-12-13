variable "function_app_name" {
  description = "Name of the Function App"
  type        = string
  default     = "my-python-function"
}

variable "runtime_version" {
  description = "Python runtime version"
  type        = string
  default     = "Python|3.12"
}

variable "floci_endpoint" {
  description = "Floci Azure endpoint"
  type        = string
  default     = "https://localhost:4577"
}