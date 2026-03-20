resource "aws_eks_node_group" "group01" {
  node_group_name = var.node_group_name
  cluster_name    = aws_eks_cluster.demo01.name

  scaling_config {
    desired_size = var.desired_size
    max_size     = var.max_size
    min_size     = var.min_size
  }

  subnet_ids = var.subnets_ids

  node_role_arn = aws_iam_role.node_role.arn

  instance_types = [var.instance-type]
  capacity_type  = "SPOT"

  depends_on = [
    aws_iam_role_policy_attachment.ng_policy
  ]
}
