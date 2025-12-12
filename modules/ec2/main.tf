resource "aws_instance" "app" {
  count         = var.instance_count
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids

  tags = {
    Name = "app-instance-${count.index}"
  }
}
