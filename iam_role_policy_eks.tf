resource "aws_iam_role_policy_attachment" "this" {
  for_each   = toset(local.eks_policy_arns)
  role       = aws_iam_role.cluster.name
  policy_arn = each.value
}