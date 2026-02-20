# S3 Module

A Terraform module for creating and managing AWS S3 buckets.

## Usage

```hcl
module "s3" {
    source = "./modules/s3"
    
    s3_bucket_name = "my-custom-bucket-name"
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `s3_bucket_name` | The name of the S3 bucket to be created | `string` | `"sjb-bucket"` |

## Outputs

| Name | Description |
|------|-------------|
| `bucket_id` | The S3 bucket ID |

## Resources

- `aws_s3_bucket` - AWS S3 bucket resource