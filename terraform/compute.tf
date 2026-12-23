resource "aws_instance" "web" {
  count                  = var.server_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[count.index % 2].id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = var.key_name
  tags                   = { Name = "techfest-web-${count.index + 1}" }
}
