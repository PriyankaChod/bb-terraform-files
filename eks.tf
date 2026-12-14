resource "aws_eks_cluster" "mycluster" {
  name     = "my-eks-cluster"
  role_arn = aws_iam_role.eks_role.arn

  vpc_config {
    subnet_ids         = [aws_subnet.subnet1.id, aws_subnet.subnet2.id]
    security_group_ids = [aws_security_group.eks-sg.id]
  }

  depends_on = [aws_iam_role_policy_attachment.eks_cluster_policy]
}

resource "aws_eks_node_group" "mynodegroup" {
  cluster_name    = aws_eks_cluster.mycluster.name
  node_group_name = "my-eks-node-group"
  node_role_arn   = aws_iam_role.nodegroup_role.arn
  subnet_ids      = [aws_subnet.subnet1.id, aws_subnet.subnet2.id]
  instance_types  = ["c7i-flex.large"]

  scaling_config {
    desired_size = 2
    max_size     = 4
    min_size     = 2
  }

  depends_on = [
    aws_iam_role_policy_attachment.nodegroup_policy,
    aws_iam_role_policy_attachment.cni_policy,
    aws_iam_role_policy_attachment.ecr_readonly,
    aws_route_table_association.subnet1-association,
    aws_route_table_association.subnet2-association,
  ]
}

resource "aws_eks_node_group" "mynodegroup2" {
  cluster_name    = aws_eks_cluster.mycluster.name
  node_group_name = "my-eks-node-group2"
  node_role_arn   = aws_iam_role.nodegroup_role.arn
  subnet_ids      = [aws_subnet.subnet1.id, aws_subnet.subnet2.id]
  ami_type        = "AL2023_x86_64_STANDARD"

  launch_template {
    id      = aws_launch_template.eks-launch-template.id
    version = aws_launch_template.eks-launch-template.latest_version
  }

  scaling_config {
    desired_size = 2
    max_size     = 4
    min_size     = 2
  }

  depends_on = [
    aws_iam_role_policy_attachment.nodegroup_policy,
    aws_iam_role_policy_attachment.cni_policy,
    aws_iam_role_policy_attachment.ecr_readonly,
    aws_route_table_association.subnet1-association,
    aws_route_table_association.subnet2-association,
  ]
}

