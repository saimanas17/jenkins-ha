resource "aws_instance" "example" {
  count                  = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.agent_sg_id]

  tags = {
    Name = "${var.instance_name}-${count.index + 1}"
  }

  subnet_id = element(var.subnet_ids, count.index % length(var.subnet_ids))
}
