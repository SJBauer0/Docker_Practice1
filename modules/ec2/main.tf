# EC2 Instance module

# --------------
#  Data sources
# --------------

# Fetch the latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
  most_recent = true
  owners      = ["amazon"]
}

# --------------
#  EC2 Resource
# --------------

resource "aws_instance" "ec2_instance" {
   ami               = data.aws_ami.amazon_linux.id
   instance_type     = var.ec2_instance_type
   subnet_id              = var.subnet_id
   vpc_security_group_ids = var.security_group_ids
   iam_instance_profile   = var.iam_instance_profile
   user_data              = var.user_data

   tags = {
    Name = var.Name
   }
}
