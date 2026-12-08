# Security and Compliance

## Security Controls

This project uses Terraform to provision AWS infrastructure with security-conscious defaults.

- VPC DNS support and DNS hostnames enabled.
- Two public and two private subnets across two Availability Zones.
- Automatic public IP assignment disabled on subnets.
- Private subnets do not have direct internet routes.
- Default VPC security group has no inbound or outbound rules.
- VPC Flow Logs capture rejected traffic.
- CloudWatch log retention is configured for 7 days.
- IAM permissions for Flow Logs are scoped to the designated log group.
- No hard-coded AWS credentials in Terraform provider configuration.

## Cost-Conscious Security Exceptions

The following Checkov findings are intentionally accepted for the development configuration:

| Checkov ID | Finding | Current decision |
|---|---|---|
| CKV_AWS_158 | CloudWatch Log Group KMS encryption | Customer-managed KMS key deferred to avoid additional cost |
| CKV_AWS_338 | CloudWatch retention of at least 365 days | Seven-day retention selected to control storage costs |

These are documented exceptions, not claims of full compliance.

## Future Production Improvements

Before using this architecture for workloads with strict compliance requirements:

- Enable customer-managed KMS encryption where required.
- Increase log retention according to the organization's retention policy.
- Review VPC Flow Logs coverage and monitoring requirements.
- Add workload-specific security groups with least-privilege rules.
- Configure remote Terraform state with encryption, versioning, and access controls.
- Review AWS costs, IAM permissions, and security findings before deployment.

## Deployment Safety

Terraform formatting, initialization, validation, and Checkov scans do not deploy infrastructure.

Any AWS deployment requires a reviewed Terraform plan and explicit approval.
