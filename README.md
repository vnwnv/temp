# Terraform - Alicloud VPC + VSwitch + ECS

This example creates:

- 1 VPC
- 1 VSwitch
- 1 Security Group (SSH 22 opened)
- 1 ECS compute instance

## Usage

1. Export Alicloud credentials (recommended):

```bash
export ALICLOUD_ACCESS_KEY="your-access-key-id"
export ALICLOUD_SECRET_KEY="your-access-key-secret"
```

2. Copy and edit variables:

```bash
cp terraform.tfvars.example terraform.tfvars
```

3. Initialize and apply:

```bash
terraform init
terraform plan
terraform apply
```

## Notes

- `availability_zone`, `image_id`, and `instance_type` can be set manually.
- If they are not set, Terraform picks a valid zone, a recent Ubuntu 22 image, and an available 2C4G instance type.
- In production, restrict `ssh_ingress_cidr` instead of using `0.0.0.0/0`.
