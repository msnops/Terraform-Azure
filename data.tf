# Package Python application
data "archive_file" "function_package" {
  type        = "zip"
  source_dir  = "${path.module}/function-code"
  output_path = "${path.module}/function.zip"
}