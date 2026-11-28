# Project Scope — Third-Party Risk Assessment

## 1. Purpose

The purpose of this assessment is to establish a structured Third-Party Risk Management (TPRM) program for Acme Financial Services.

The assessment evaluates third-party vendors that provide technology services, process sensitive information, or support critical business operations.

The program is designed to identify, evaluate, document, and reduce risks introduced through external business relationships.

## 2. Business Background

Acme Financial Services is a fictional financial services organization operating customer-facing applications in an AWS cloud environment.

The organization depends on external providers for cloud infrastructure, payment processing, customer communications, software development, and business operations.

These relationships create potential security, privacy, operational, and compliance risks.

## 3. Assessment Objectives

The assessment will:

- Establish a centralized vendor inventory.
- Classify vendors based on criticality and data sensitivity.
- Evaluate vendor cybersecurity and compliance controls.
- Identify weaknesses in vendor security practices.
- Calculate inherent and residual vendor risk.
- Track security evidence and documentation.
- Recommend corrective actions for identified weaknesses.
- Provide management with risk-based vendor recommendations.

## 4. Assessment Scope

The following areas are included:

### Vendor Governance
- Vendor identification and ownership
- Business criticality classification
- Vendor onboarding requirements
- Periodic vendor reassessments
- Contractual security requirements

### Information Security
- Identity and access management
- Multi-factor authentication
- Encryption at rest and in transit
- Vulnerability and patch management
- Security monitoring and logging
- Endpoint and network security

### Data Protection and Privacy
- Customer information handling
- Data classification
- Data retention and disposal
- Privacy safeguards
- Data breach notification requirements

### Incident Response
- Security incident response procedures
- Incident escalation
- Breach notification
- Communication responsibilities

### Business Continuity
- Disaster recovery planning
- Backup procedures
- Recovery objectives
- Business continuity testing

### Compliance and Assurance
- SOC 2 reporting
- Security policies
- Regulatory obligations
- Independent security assessments
- Contractual compliance requirements

### Fourth-Party Risk
- Subcontractor identification
- Critical service dependencies
- Downstream data access
- Fourth-party security oversight

## 5. Vendor Assessment Population

The simulated assessment includes five third-party vendors:

| Vendor ID | Vendor Name | Service |
|---|---|---|
| V-001 | Amazon Web Services | Cloud Infrastructure |
| V-002 | Stripe | Payment Processing |
| V-003 | Microsoft | Productivity and Identity Services |
| V-004 | Twilio | Customer Communications |
| V-005 | Datadog | Monitoring and Observability |

These vendors are fictional assessment subjects for portfolio demonstration purposes. The assessment does not represent actual security findings or certifications of these companies.

## 6. Risk Classification

Vendors will be classified according to:

- Business criticality
- Data sensitivity
- System access
- Operational dependency
- Regulatory exposure

### Vendor Criticality

Critical:
Vendor failure or compromise could significantly disrupt essential operations or expose highly sensitive information.

High:
Vendor supports important business functions or processes sensitive information.

Moderate:
Vendor supports routine business activities with limited sensitive data exposure.

Low:
Vendor has limited operational importance and minimal access to sensitive information.

## 7. Assessment Methodology

Each vendor will undergo a structured assessment process:

1. Vendor identification and inventory.
2. Business criticality classification.
3. Inherent risk evaluation.
4. Security questionnaire review.
5. Evidence request and tracking.
6. Security control assessment.
7. Risk finding documentation.
8. Residual risk calculation.
9. Remediation recommendations.
10. Management review and approval.

## 8. Risk Scoring

Likelihood and impact will each be scored from 1 to 5.

Risk Score = Likelihood × Impact

| Score | Risk Rating |
|---|---|
| 1–4 | Low |
| 5–9 | Moderate |
| 10–16 | High |
| 17–25 | Critical |

Inherent risk is assessed before considering vendor controls.

Residual risk is assessed after evaluating documented control effectiveness.

## 9. Out of Scope

The following activities are excluded:

- Actual penetration testing of vendors.
- Direct access to vendor production environments.
- Independent verification of vendor certifications.
- Collection of confidential vendor audit reports.
- Legal opinions regarding contractual enforceability.
- Actual regulatory compliance certification.
- Live security monitoring of vendor environments.

## 10. Assumptions and Limitations

- All assessment results are simulated.
- Vendor information is used as illustrative portfolio material.
- Evidence is not considered verified unless explicitly documented as such.
- Actual vendor security posture may differ from the simulated assessment.
- Risk ratings are illustrative and do not constitute independent vendor opinions.

## 11. Deliverables

The completed project will include:

- Vendor inventory
- Vendor risk assessments
- Security questionnaire
- Evidence tracker
- Vendor risk register
- Control assessment
- Remediation plans
- Executive summary
- Assessment validation scripts

## 12. Success Criteria

The project will be considered complete when:

- All five vendors are documented.
- Each vendor has a completed risk assessment.
- Security control gaps are identified.
- Risk calculations are validated.
- Evidence requests are tracked.
- Remediation recommendations are documented.
- Executive reporting is completed.
- Project files are validated and published to GitHub.

## 13. Project Status

In Progress
