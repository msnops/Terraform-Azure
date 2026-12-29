# Also add this line inside the provider's "endpoints" block in main.tf:
#   ecr = var.floci_endpoint

resource "aws_ecr_repository" "helm" {
  for_each = toset(["helm/nginx", "helm/hello-world"])

  name                 = each.key
  image_tag_mutability = "IMMUTABLE"
}

output "helm_repositories" {
  value = { for k, r in aws_ecr_repository.helm : k => r.repository_url }
}