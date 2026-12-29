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

variable "floci_azure_endpoint" {
  description = "Floci Azure endpoint"
  type        = string
  default     = "https://localhost:4577"
}

variable "floci_aws_endpoint" {
  type    = string
  default = "http://localhost:4566"
}

# Names match folders under eks/clusters/ in the Argo CD repo
variable "cluster_names" {
  type    = set(string)
  default = ["eks-ptp-nv-sit-1", "eks-ptp-nv-dev-1"]
}

variable "kubernetes_version" {
  type    = string
  default = "1.33"
}

