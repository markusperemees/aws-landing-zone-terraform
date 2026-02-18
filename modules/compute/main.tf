# Bastion instance in public subnet
resource "aws_instance" "bastion" {
  ami           = var.ami_id
  instance_type = "t3.micro"
  subnet_id     = var.public_subnet_ids[0]
  vpc_security_group_ids = [var.public_sg_id]
  iam_instance_profile = var.instance_profile_name
  user_data = <<-EOF
              #!/bin/bash
              # SSM agent already installed on AL2023
              EOF

  tags = merge(var.tags, {
    Name = "${var.project_name}-bastion"
  })
}

resource "aws_instance" "private" {
  ami           = var.ami_id
  instance_type = "t3.micro"
  subnet_id     = var.private_subnet_ids[0]
  vpc_security_group_ids = [var.private_sg_id]
  iam_instance_profile = var.instance_profile_name
  user_data = <<-EOF
              #!/bin/bash
              # SSM agent already installed on AL2023
              EOF

  tags = merge(var.tags, {
    Name = "${var.project_name}-private"
  })
}
