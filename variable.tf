variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "cluster-name" {
  description = "Name of EKS cluster"
  type        = string
  default     = "cluster-kse"
}

variable "instance-type" {
  description = "EC2 instance type for nodes"
  type        = string
  default     = "t3.small"
}

variable "desired_size" {
  description = "Desired size of nodes "
  default     = 1
  type        = number
}

variable "max_size" {
  description = "Max size of EKS Cluster"
  type        = number
  default     = 2
}

variable "min_size" {
  description = "Min size of EKS Cluster"
  type        = number
  default     = 1
}

variable "node_group_name" {
  description = "Node group name"
  default     = "Group01"
  type        = string
}

variable "subnets_ids" {
  description = "List of the subnetes"
  type        = list(string)
}