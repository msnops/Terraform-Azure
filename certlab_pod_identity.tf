# Lets the certificate Job (certlab/vault-auth) import into Floci ACM with EKS Pod Identity.
locals {
  certlab_cluster = "eks-ptp-nv-dev-1" # where the Harness delegate and the Job run
}

resource "aws_iam_role" "certlab_acm" {
  name = "certlab-acm-podidentity"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = ["sts:AssumeRole", "sts:TagSession"]
      Principal = { Service = "pods.eks.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "certlab_acm" {
  name = "acm-import"
  role = aws_iam_role.certlab_acm.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      { Effect = "Allow", Action = "acm:ListCertificates", Resource = "*" },
      {
        Effect = "Allow"
        Action = ["acm:ImportCertificate", "acm:GetCertificate",
        "acm:ListTagsForCertificate", "acm:AddTagsToCertificate"]
        Resource = "arn:aws:acm:us-east-1:*:certificate/*"
      }
    ]
  })
}

resource "aws_eks_addon" "certlab_pod_identity" {
  cluster_name = aws_eks_cluster.this[local.certlab_cluster].name
  addon_name   = "eks-pod-identity-agent"
}

resource "aws_eks_pod_identity_association" "certlab_acm" {
  cluster_name    = aws_eks_cluster.this[local.certlab_cluster].name
  namespace       = "certlab"
  service_account = "vault-auth"
  role_arn        = aws_iam_role.certlab_acm.arn
  depends_on      = [aws_eks_addon.certlab_pod_identity]
}
