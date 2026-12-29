\# Lab 4.3 — Negative PR Evidence



\## Run information



\- GitHub Actions run: `52614649508`

\- Workflow: `grc-gate`

\- Pull request: \[PR #2 — Test red PR SC-28](https://github.com/ams-grc-gitlab/cgep-labs/pull/2)

\- Branch: `test-red-pr-sc28`

\- Commit: `43980ee`

\- Test purpose: Verify that missing S3 server-side encryption is detected before infrastructure deployment.



\## Results



| Validation | Result | Observation |

|---|---|---|

| Terraform plan | PASS | Plan generated successfully |

| SC-28 | FAIL | Primary S3 bucket missing encryption configuration |

| AC-3 | PASS | One successful policy evaluation |

| CM-6 | PASS | One successful policy evaluation |

| tfsec | FAIL | HIGH severity: bucket encryption not enabled |



\## Evidence files



\- `conftest-results.json` — automated NIST control policy results

\- `tfsec.sarif` — infrastructure security scan findings

\- `plan.txt` — Terraform plan output

\- `sc28-positive.json` / `sc28-negative.json` — SC-28 test evidence

\- `ac3-positive.json` / `ac3-negative.json` — AC-3 test evidence

\- `cm6-positive.json` / `cm6-negative.json` — CM-6 test evidence



\## Conclusion



The pipeline successfully generated a Terraform plan and evaluated it against automated compliance policies.



The SC-28 policy detected the missing encryption configuration, and tfsec independently identified the same security weakness.



The workflow failed as intended, demonstrating preventive compliance validation before deployment.



\*\*This is a deliberately noncompliant test. It must not be merged into the production implementation.\*\*

