resource "aws_eks_cluster" "demo01" {
  name = var.cluster-name

  vpc_config {
    subnet_ids              = var.subnets_ids
    endpoint_public_access  = true
    endpoint_private_access = true
  }

  role_arn = aws_iam_role.cluster.arn

  depends_on = [
    aws_iam_role_policy_attachment.this
  ]

}