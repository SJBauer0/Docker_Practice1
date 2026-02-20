# AWS S3 Bucket Terraform Module

This module manages the creation and basic configuration of an **Amazon S3 Bucket**. It provides a simple way to provision storage resources with standardized tagging and easy access to the bucket's identifiers for use in other modules.

## Features

* **Customizable Naming**: Define unique bucket names via variables.
* **Standardized Tagging**: Automatically applies identifying tags to resources.
* **Referential Outputs**: Exports both the Bucket ID and ARN for integration with IAM policies or CloudFront distributions.

## Usage

```hcl
module "storage_bucket" {
  source = "./modules/s3"

  s3_bucket_name = "my-application-assets-2026"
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
| `s3_bucket_name` | The unique name of the S3 bucket to be created | `string` | `"my-terraform-s3-bucket-sjb-2026"` | No |

## Outputs

| Name | Description |
| --- | --- |
| `bucket_id` | The name (ID) of the created S3 bucket |
| `bucket_arn` | The Amazon Resource Name (ARN) of the bucket |

---