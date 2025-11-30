resource "aws_instance" "roboshop" {
  count                  = length(var.instances)
  ami                    = data.aws_ami.joindevops.id
  instance_type          = lookup(var.instance_type, terraform.workspace)
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = {
    Name = "${local.instance_base_name}-${var.instances[count.index]}"
    Project = "roboshop"
    terraform = true
  }
}

resource "aws_security_group" "allow_all" {
  name        = var.sg_name
  description = var.sg_description


  ingress {
    description = "Allow all inbound traffic"
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1" # -1 signifies all protocols
    cidr_blocks = var.cidr_blocks
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1" # -1 signifies all protocols
    cidr_blocks = var.cidr_blocks
  }

  tags = var.sg_tags
}