# AWS EC2 Instance Terraform Module

This Terraform module simplifies the deployment of an **Amazon EC2 instance**. It automatically fetches the latest **Amazon Linux 2 AMI** and allows for flexible configuration of networking, IAM roles, and initialization scripts via user data.

## Features

* **Dynamic AMI Selection**: Automatically stays up-to-date by fetching the latest Amazon Linux 2 HVM AMI.
* **Customizable Networking**: Easily attach the instance to specific subnets and security groups.
* **IAM Integration**: Support for IAM instance profiles to grant the instance specific AWS permissions.
* **Bootstrap Ready**: Includes a `user_data` variable for passing shell scripts or cloud-init configurations.

## Usage

```hcl
module "web_server" {
  source = "./modules/ec2"

  Name                 = "primary-web-server"
  ec2_instance_type    = "t3.small"
  subnet_id            = "subnet-0123456789abcdef0"
  security_group_ids   = ["sg-0a1b2c3d4e5f6g7h8"]
  iam_instance_profile = "EC2-S3-ReadOnly-Role"
  user_data            = file("scripts/init.sh")
}

```

## Requirements

| Name | Version |
| --- | --- |
| **Terraform** | >= 0.12 |
| **AWS Provider** | >= 3.0 |

## Inputs

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
| `Name` | Name tag for the EC2 instance | `string` | n/a | **Yes** |
| `subnet_id` | The VPC Subnet ID to launch in | `string` | n/a | **Yes** |
| `security_group_ids` | List of security group IDs to associate with | `list(string)` | n/a | **Yes** |
| `iam_instance_profile` | IAM instance profile name for the instance | `string` | n/a | **Yes** |
| `user_data` | The user data to provide when launching the instance | `string` | n/a | **Yes** |
| `ec2_instance_type` | EC2 instance type for deploying resources | `string` | `"t3.micro"` | No |
| `aws_region` | AWS region for deploying resources | `string` | `"us-east-1"` | No |

## Outputs

| Name | Description |
| --- | --- |
| `ec2_id` | The ID of the created EC2 instance |
