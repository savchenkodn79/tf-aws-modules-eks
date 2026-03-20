resource "aws_iam_role_policy_attachment" "ng_policy" {

  for_each   = toset(local.node_group_policy_arns)
  role       = aws_iam_role.node_role.name
  policy_arn = each.value

}
