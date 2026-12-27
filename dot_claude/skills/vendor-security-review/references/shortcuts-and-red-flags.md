# Shortcuts and red flags

Run every item. For each hit, record evidence (page / source) and severity.

## Scope shortcuts
- Service the user buys is outside the system boundary, or only one region/product is in scope.
- Only Security TSC when Availability/Confidentiality matter for the use case.
- Material subprocessors carved out and their reports not provided.
- Recently acquired product or new platform excluded "until next period."
- AI/ML features, data pipelines, or support tooling that touch customer data not described.
- Corporate IT (laptops, email, identity provider) excluded, so phishing-to-prod paths are untested.

## Audit-effort shortcuts
- Type I only from a mature vendor; repeated short (≈3 month) Type II windows.
- Opinion issued days after period end on a large report, or very long lag.
- Tests are mostly inquiry or "inspected the policy"; no reperformance anywhere.
- Sample sizes missing or below the ranges in soc-report-checklist.md.
- Zero exceptions across a large control set with thin procedures.
- Many "no occurrence — not tested" results for core controls.
- Controls tested once at a point in time inside a Type II period ("inspected configuration on <date>") with no evidence of change control over that config.
- Population completeness never addressed (auditor sampled from a list provided by management without validating it).
- Identical control wording and test steps to a compliance-platform template, with no vendor-specific detail.
- Pen test, DR test, or tabletop "performed" per the control but evidence is an attestation from management.

## Exception handling
- Exceptions waved away by management responses with no auditor comment on criteria impact.
- Same exception repeated from prior year (ask for prior report).
- Exceptions in access removal, MFA, change approval, or vuln remediation — always relevant.

## Auditor red flags
- Not a licensed CPA firm, or licensed entity name differs from report.
- No peer review record, or peer review fail / pass with deficiencies citing attest work.
- Same firm did readiness/implementation for the vendor.
- Disciplinary or enforcement history; credible reports of fabricated or rubber-stamped reports.
- Auditor switched to a cheaper/lesser-known firm after a qualified opinion or exceptions.

## Disclosure / honesty red flags
- "No significant incidents" while public breach reports exist in the period.
- Trust-center marketing claims (e.g. "SOC 2 compliant", "ISO certified") that overstate scope, use expired certificates, or describe a Type I as "SOC 2 certified" (there is no SOC 2 certification).
- Questionnaire answers that contradict the report (e.g. questionnaire claims SSO enforcement; report shows MFA exception).
- Bridge letter covering more than ~3 months, or bridge letters chained across periods instead of a new report.
- Vendor refuses to share the full report and offers only a SOC 3 or a summary letter.
- Document formatting anomalies, impossible dates, or an auditor that can't be found → recommend confirming with the auditor directly.
