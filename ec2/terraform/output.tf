output "Node_Public_IP" {
  value = aws_instance.my_node.public_ip
  description = "Public IP for the node"
}