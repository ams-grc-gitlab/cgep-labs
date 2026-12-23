\# Lab 3.3 – Rego Compliance Policy Library



\## Overview

Automated compliance policies using Open Policy Agent (OPA) and Rego against Terraform plan JSON.



\## Policy Inventory



| Policy | NIST Control | Severity | Requirement |

|---|---|---|---|

| sc28\_encryption.rego | SC-28 | High | Require CMEK encryption for GCS buckets |

| ac3\_no\_public.rego | AC-3 | Critical | Prevent public GCS access and public management ports |

| cm6\_required\_tags.rego | CM-6 | Medium | Require four standard compliance labels |



\## Testing

\- OPA version: 1.23.3

\- Automated tests: 8

\- Passing tests: 8

\- Failed tests: 0



\## Evidence

\- Terraform plan JSON

\- OPA policy evaluation outputs

\- Automated test results



\## Safety

Terraform plan only. No infrastructure was deployed.

