resource "aws_instance" "this" {
  count = length(var.subnet_ids)

  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_ids[count.index]
  vpc_security_group_ids = var.security_group_ids
  key_name               = var.key_name
  user_data              = var.user_data

  associate_public_ip_address = var.associate_public_ip

  tags = {
    Name = "${var.project_name}-${var.name}-${count.index + 1}"
  }
}
