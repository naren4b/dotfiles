# create EC2 resource
resource "aws_instance" "my_node" {
  ami           = "ami-03db9d0d2480429f1 " # Change it Ubuntu Server 26.04 LTS (HVM), SSD Volume Type
  instance_type = var.cluster_node_type
  key_name      = var.key_pair
  associate_public_ip_address = true
  vpc_security_group_ids = [
    aws_security_group.my_sg.id
  ]
  root_block_device {
    volume_size = 20
  }
  tags =  merge(var.tags, {
    Name = var.node_name
} )
}

resource "aws_security_group" "my_sg" {
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}