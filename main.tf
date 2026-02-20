# -----------------------------
#   Modules for EC2 instances
# -----------------------------

module "ec2_instance_1" {
  source               = "./modules/ec2"
  ec2_instance_type    = var.ec2_instance_type
  user_data            = file("docker_install.sh")
  subnet_id            = aws_subnet.sjb-subnet.id
  security_group_ids   = [aws_security_group.ec2_instance_sg_1.id]
  iam_instance_profile = aws_iam_instance_profile.ec2_unified_profile.name
  Name                 = var.ec2_name_1
}

module "ec2_instance_2" {
  source               = "./modules/ec2"
  ec2_instance_type    = var.ec2_instance_type
  user_data            = file("docker_pull_image.sh")
  subnet_id            = aws_subnet.sjb-subnet.id
  security_group_ids   = [aws_security_group.ec2_instance_sg_2.id]
  iam_instance_profile = aws_iam_instance_profile.ec2_unified_profile.name
  Name                 = var.ec2_name_2
}

# -----------------------------
#          Modules S3
# -----------------------------

module "s3_bucket" {
  source         = "./modules/s3"
  s3_bucket_name = var.s3_bucket_name
}

# ----------------------------
#   SGs for  EC2 instance 1
# ----------------------------

# Route to allow internet access
resource "aws_security_group" "ec2_instance_sg_1" {
  name        = "ec2-instance-sg-1"
  description = "Security group for EC2 instance 1"
  vpc_id      = aws_vpc.sjb-vpc.id
}

# Ingress rule to allow HTTP access only from local laptop IP address
resource "aws_vpc_security_group_ingress_rule" "ec2_sg_1_ingress" {
  security_group_id = aws_security_group.ec2_instance_sg_1.id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
  cidr_ipv4   = "${var.LaptopIPv4Address}/32"

}

# Egress rule for outbound traffic to allow access to the internet
resource "aws_vpc_security_group_egress_rule" "sjb-sg-egress" {
  security_group_id = aws_security_group.ec2_instance_sg_1.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443

}

# ----------------------------
#   SGs for  EC2 instance 2
# ----------------------------

# Route to allow internet access for EC2 instance 2
resource "aws_security_group" "ec2_instance_sg_2" {
  name        = "ec2-instance-sg-2"
  description = "Security group for EC2 instance 2"
  vpc_id      = aws_vpc.sjb-vpc.id
}

# Egress rule for outbound traffic to allow access to the internet
resource "aws_vpc_security_group_egress_rule" "sjb-sg-egress-2" {
  security_group_id = aws_security_group.ec2_instance_sg_2.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443

}

# Ingress rule to allow HTTP access only from local laptop IP address
resource "aws_vpc_security_group_ingress_rule" "ec2_sg_2_ingress" {
  security_group_id = aws_security_group.ec2_instance_sg_2.id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"

}

# -----------------------------------------------------
#   Unified IAM Role, Policies, and Instance Profile
# -----------------------------------------------------

# IAM Role for the EC2 Instances with S3 Access and SSM Permissions
resource "aws_iam_role" "ec2_unified_role" {
  name = "ec2-unified-app-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# The Fixed Custom Policy for S3 Access
resource "aws_iam_policy" "ec2_access_s3_policy" {
  name        = "EC2AccessS3Policy"
  description = "Policy to allow EC2 instances to access the S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket"
        ]
        # This points to the S3 bucket created by the module, allowing both bucket-level and object-level permissions
        Resource = [
          module.s3_bucket.bucket_arn,
          "${module.s3_bucket.bucket_arn}/*"
        ]
      }
    ]
  })
}

# Attach the Custom S3 Policy to the Role
resource "aws_iam_role_policy_attachment" "s3_policy_attach" {
  role       = aws_iam_role.ec2_unified_role.name
  policy_arn = aws_iam_policy.ec2_access_s3_policy.arn
}

# Attach the AWS Managed Policy for SSM to the Role
resource "aws_iam_role_policy_attachment" "ssm_policy_attach" {
  role = aws_iam_role.ec2_unified_role.name
  # Policy for Systems Manager core functionality
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Create the Instance Profile (The wrapper that connects the role to the EC2 instances)
resource "aws_iam_instance_profile" "ec2_unified_profile" {
  name = "ec2-unified-profile"
  role = aws_iam_role.ec2_unified_role.name
}


