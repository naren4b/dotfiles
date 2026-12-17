variable "region" {
type = string
default = "ap-south-1"
description = "AWS region"
}

#provide your key name
variable "key_pair" {
  description = "The name of the key pair to use for EC2 instances"
  default = "my-ec2"
  type        = string
}

variable "tags" {
type = map(string)
default = {
    terraform  = "true"
    app = "service-name"
}
description = "Tags to apply to all resources"
}

variable "node_name" {
  default = "my-node"
}

variable "cluster_node_type" {
type = string
default = "t2.medium" 
}