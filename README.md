# Third-Party Risk Assessment (TPRM)

**Portfolio Project | Governance, Risk, and Compliance (GRC) | Cloud Security**

## Project Overview

This project demonstrates a structured Third-Party Risk Management (TPRM) program for a fictional financial services organization, Acme Financial Services.

The assessment evaluates five illustrative technology vendors supporting cloud infrastructure, payment processing, identity and productivity, customer communications, and monitoring.

The project demonstrates how a GRC analyst can organize vendor information, assess inherent and residual risk, request security evidence, evaluate control areas, document remediation actions, and communicate third-party risk to management.

**Assessment date:** November 28, 2026  
**Environment:** Simulated cloud-based financial services organization  
**Assessment type:** Simulated third-party risk assessment

## Project Objectives

- Build and maintain a centralized vendor inventory.
- Evaluate vendor inherent and residual risk.
- Develop a structured vendor security questionnaire.
- Track security evidence requests and review status.
- Document third-party risks and control assessments.
- Create risk-based remediation plans.
- Identify critical vendor dependencies and continuity considerations.
- Automate assessment data validation using PowerShell.

## Vendors in Scope

| Vendor | Service Category | Business Criticality |
|---|---|---|
| Amazon Web Services | Cloud Infrastructure | Critical |
| Stripe | Payment Processing | Critical |
| Microsoft | Productivity and Identity Services | High |
| Twilio | Customer Communications | High |
| Datadog | Monitoring and Observability | High |

These vendors are included to demonstrate a range of third-party service dependencies. The assessment findings are illustrative and are not claims about the actual security posture of these companies.

## Assessment Deliverables

| Deliverable | Records |
|---|---:|
| Vendor inventory | 5 vendors |
| Vendor risk assessments | 5 assessments |
| Vendor security questionnaire | 20 questions |
| Evidence tracker | 25 evidence requests |
| Vendor risk register | 12 risks |
| Vendor control assessment | 25 controls |
| Vendor remediation plan | 12 actions |
| Vendor dependency matrix | 5 vendor analyses |
| Automated validation script | 28 validation checks |

## Risk Assessment Methodology

The project uses a five-point likelihood and impact scale.

**Risk Score = Likelihood × Impact**

| Score | Risk Rating |
|---|---|
| 1–4 | Low |
| 5–9 | Moderate |
| 10–16 | High |
| 17–25 | Critical |

Inherent risk represents risk before considering existing controls. Residual risk represents the remaining risk after the assumed effect of controls.

The scoring methodology is documented in `docs/risk-scoring-methodology.md`.

## Framework Alignment

The project draws on concepts and guidance associated with:

- NIST Cybersecurity Framework (CSF) 2.0
- NIST SP 800-161, Cybersecurity Supply Chain Risk Management Practices
- SOC 2 Trust Services Criteria
- Risk-based vendor due diligence
- Business continuity and third-party dependency management

These references provide methodological context. This project is not a certification, compliance attestation, or independent audit.

## Automated Validation

A PowerShell validation script is included:

` scripts/validate-assessment.ps1 `

The script checks:

- Required project files.
- Expected record counts.
- Unique vendor, evidence, risk, control, and remediation IDs.
- Vendor reference integrity.
- Inherent and residual risk calculations.
- Risk rating accuracy.
- Remediation-to-risk references.
- Control-to-evidence references.

**Latest validation result:** 28 checks passed, 0 failed.

To run the validation script in Windows PowerShell when local execution policy blocks scripts, use:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\scripts\validate-assessment.ps1"
```

## Repository Structure

```text
third-party-risk-assessment/
│
├── README.md
│
├── data/
│   └── vendor-inventory.csv
│
├── assessments/
│   ├── vendor-risk-assessments.csv
│   ├── vendor-security-questionnaire.csv
│   ├── evidence-tracker.csv
│   ├── vendor-risk-register.csv
│   ├── vendor-control-assessment.csv
│   └── vendor-remediation-plan.csv
│
├── docs/
│   ├── project-scope.md
│   ├── vendor-due-diligence-report.md
│   ├── vendor-risk-management-policy.md
│   ├── executive-summary.md
│   ├── risk-scoring-methodology.md
│   ├── vendor-dependency-matrix.md
│   └── project-deliverables-inventory.md
│
├── scripts/
│   └── validate-assessment.ps1
│
└── screenshots/
    ├── 01-validation-results.png
    ├── 02-vendor-inventory.png
    ├── 03-vendor-risk-register.png
    ├── 04-vendor-control-assessment.png
    ├── 05-vendor-remediation-plan.png
    ├── 06-vendor-security-questionnaire.png
    └── 07-evidence-tracker.png
```

## Key GRC Skills Demonstrated

- Third-Party Risk Management (TPRM)
- Vendor due diligence
- Inherent and residual risk assessment
- Risk register development
- Security questionnaire design
- Evidence collection tracking
- Control assessment
- Remediation planning
- Business continuity and dependency analysis
- NIST and SOC 2 framework familiarity
- PowerShell-based GRC data validation
- Executive reporting and documentation

## Important Assessment Limitations

This is a simulated portfolio exercise using fictional assessment results and illustrative risk scenarios involving real vendor names.

No actual vendor security questionnaires, confidential reports, contracts, or independent assurance documents were collected or reviewed.

Evidence requests are marked as simulated and not collected. Control effectiveness assumptions are not independently verified. No actual vendor security certification or compliance status is asserted.

## Project Status

- [x] Vendor inventory and assessments created
- [x] Security questionnaire and evidence tracker created
- [x] Risk register and control assessment created
- [x] Remediation plan created
- [x] Policy and supporting documentation created
- [x] Vendor dependency analysis created
- [x] Automated validation completed successfully
- [x] Final screenshots added
- [ ] GitHub publication completed

---
**Project:** Third-Party Risk Assessment  
**Focus:** GRC | Third-Party Risk | Cloud Security

