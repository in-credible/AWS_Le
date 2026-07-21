# Terraform AWS Starter

A reusable Terraform foundation for an AWS DevOps lab. It creates:

- One VPC
- Two public subnets
- Two private subnets
- An Internet Gateway
- Public and private route tables
- A baseline security group with no inbound access

No NAT Gateway, EC2 instance, load balancer, or database is created by default.

## Prerequisites

- Terraform installed
- AWS CLI installed
- AWS credentials configured with permission to create VPC resources

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Destroy

```bash
terraform destroy
```

## Recommended workflow

1. Use a dedicated AWS sandbox account.
2. Review every `terraform plan` before applying.
3. Store state remotely for team use.
4. Do not commit `terraform.tfvars`, state files, or credentials.
5. Add CI checks for `terraform fmt`, `terraform validate`, and a security scanner.

## Notes

The private subnets do not have outbound internet access because this starter intentionally does not create a NAT Gateway. That keeps the default deployment simpler and avoids NAT Gateway charges.
