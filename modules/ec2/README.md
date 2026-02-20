# Terraform EC2 Module

Minimal Terraform module to create an EC2 instance.

## Description
Creates an EC2 instance using a referenced AMI and IAM instance profile. The module expects a data source `data.aws_ami.nginx_ami` and an IAM role `aws_iam_role.ec2_s3_role` to be present (either defined in this module or provided by the caller).

## Requirements
- Terraform 0.12+ (adjust as needed)
- AWS provider configured

## Inputs
- ec2_instance_type (string, default: "t2.micro") — EC2 instance type.
- aws_region (string, default: "us-east-1") — AWS region (currently used as availability zone in the module).
- name (string) — Name tag / identifier.
- user_data (string) — User data script.
- subnet_id (string) — Subnet ID for the instance.
- security_group_ids (list(string)) — Security group IDs.

## Outputs
- ec2_id — The created EC2 instance ID.

## Example
```hcl
module "ec2" {
    source            = "./modules/ec2"
    name              = "example"
    ec2_instance_type = "t2.micro"
    aws_region        = "us-east-1"
    user_data         = file("bootstrap.sh")
    subnet_id         = module.vpc.public_subnet_id
    security_group_ids = [aws_security_group.web_sg.id]
}
```

## Notes
- Ensure `data.aws_ami.nginx_ami` is defined and returns the desired AMI.
- Ensure `aws_iam_role.ec2_s3_role` (or adjust `iam_instance_profile`) exists and is configured for the instance.
- Adjust `availability_zone` vs `region` usage if needed.
