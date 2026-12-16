# Compliant GCS Bucket Terraform Module

## Purpose

This reusable Terraform module provisions a Google Cloud Storage (GCS)
bucket with security and compliance-oriented configurations.

It uses Google Cloud KMS for customer-managed encryption keys (CMEK)
and applies consistent access, retention, versioning, and labeling controls.

## Security Configuration

- Customer-managed encryption key (CMEK).
- Cloud KMS key rotation every 90 days.
- Uniform bucket-level access enabled.
- Public access prevention enforced.
- Object versioning enabled.
- Configurable object retention period.
- Required compliance labels applied.
- Bucket retention policy remains unlocked for lab cleanup.

## NIST SP 800-53 Control Mapping

| Control | Implementation |
|---|---|
| SC-12 | Cloud KMS key establishment and management |
| SC-13 | Cryptographic protection using Cloud KMS |
| SC-28 | Encryption of information at rest using CMEK |
| AC-3 | Uniform bucket-level access and public access prevention |
| CM-6 | Versioning and standardized configuration labels |
| AU-11 | Object-retention capability; audit-log retention must be assessed separately |

## Lab Consumers

- compliant-gcs: Development environment with 30-day object retention.
- compliant-gcs-prod: Production configuration with 365-day retention.
- compliant-gcs-negative: Negative test for invalid production retention.

Only the development configuration is intended to be applied in this lab.

## Evidence

Deployment evidence is stored under:

`evidence/lab-2-4/`

Files include the Terraform plan and compliance attestation.

Live Google Cloud verification should also be performed to confirm
that deployed settings match the Terraform configuration.
EOF
