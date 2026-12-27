# SOC report checklist

A SOC 2 report (AICPA AT-C 205 / DC 200 / TSP 100) normally has five parts. Work through each; cite page numbers.

## Section I — Independent service auditor's report (the opinion)

- **Opinion type.** Unmodified (clean) / qualified ("except for") / adverse / disclaimer. Any modification is a High finding — read the basis paragraph closely.
- **Report type.** Type I = design at a point in time only; says nothing about operation. Type II = design + operating effectiveness over a period. A Type I from a vendor operating for >1 year is a shortcut.
- **Period.** Type II windows under 6 months are weak; 3 months is acceptable only for a first report. Repeated 3-month windows = shortcut. Note the gap between period end and today: >12 months is stale; >3 months beyond period end needs a bridge letter.
- **Dates.** Opinion date must be after period end. Typical lag is 1–3 months. Lag of days on a large report suggests rushed work; >6 months suggests trouble. An opinion dated before period end is impossible — treat the document as suspect.
- **Signatory.** Must be a licensed CPA firm (signed with the firm name, city/state). A non-CPA "compliance firm" or individual cannot issue a SOC report. Note the firm name exactly for auditor research.
- **Emphasis-of-matter / other-matter paragraphs**, "inclusive" vs "carve-out" language, and any statement that certain criteria were not addressed.
- **Use restriction.** SOC 2 is restricted to the service org, user entities, and "specified parties." SOC 3 is general-use and contains no test detail — a SOC 3 alone cannot support a real review.

## Section II — Management's assertion
- Should mirror the opinion's scope, period, and criteria. Any mismatch (different system name, period, or TSC list) is a finding.
- Signed by a named officer.

## Section III — System description
- **Boundary.** Does the named system include the specific product, region, and deployment model the user buys? Many vendors scope only their flagship product or a single region. A mismatch is High.
- **Components.** Infrastructure, software, people, procedures, data. Look for named production environments, data stores, and locations.
- **Trust Services Criteria in scope.** Security (common criteria, CC1–CC9) is mandatory. Availability, Confidentiality, Processing Integrity, Privacy are optional — check whether ones the user needs (e.g. Availability for a critical SaaS, Confidentiality for sensitive data) are excluded.
- **Subservice organizations.** List each (AWS, Azure, GCP, Snowflake, Stripe, Okta…). Carve-out = their controls are excluded; the user needs those providers' reports or must accept the risk. Inclusive = auditor tested them (rare). Check every carved-out provider that stores or processes customer data is listed — an unlisted one found elsewhere in the report is a finding.
- **CSOCs (complementary subservice organization controls).** Long CSOC lists can hide most of the real security work.
- **CUECs (complementary user entity controls).** Extract them all; they become the user's obligations. Flag ones the user likely doesn't do.
- **Significant changes during the period** and **incidents disclosed** (DC 200 requires disclosure of significant incidents). "No incidents" from a vendor with a public breach in the window is High.
- **Boilerplate.** Generic text that could describe any company (no named systems, tools, team sizes, or locations) often comes from compliance-automation templates. Not disqualifying, but lowers confidence that the auditor examined the real environment.

## Section IV — Controls, tests, and results (Type II)

For each control, read the control description, the test procedure, and the result.

**Test procedure strength** (weakest → strongest): inquiry < observation < inspection < reperformance. Inquiry alone never supports operating effectiveness. Many key controls tested only by inquiry + inspecting a policy document = shortcut.

**Sample sizes.** Common practice ranges by control frequency:

| Frequency | Population | Typical sample |
|---|---|---|
| Annual | 1 | 1 |
| Quarterly | 4 | 2 |
| Monthly | 12 | 2–5 |
| Weekly | 52 | 5–15 |
| Daily | ~250–365 | 20–40 |
| Multiple times daily / per-event | large | 25–60 |

Samples below these, or tests that never state a sample size, are findings. Automated controls may be tested once with evidence of change control over the configuration — check that's stated.

**"No exceptions noted" on every control** with thin procedures is a warning sign, not reassurance. Most real Type II reports of any size have at least a few exceptions.

**"Not tested — no occurrence"** (no new hires, no terminations, no incidents, no changes) means the control's operation was never demonstrated. Fine for one or two controls; for core controls (offboarding, incident response, change management) it's a gap. A growing company claiming zero terminations in 12 months is implausible.

**Exceptions.** For each: what failed, sample size vs failures, auditor's conclusion, management response. Management responses are unaudited — check whether the auditor says the exception affected achievement of the criterion. Exceptions in logical access, offboarding, MFA, change approval, or vulnerability remediation are relevant to almost any user.

**Key controls to confirm are present and tested with real evidence:**
- MFA on production, admin, VPN, email, source control
- Quarterly (or better) user access reviews, with evidence of removals
- Timely offboarding (state the SLA and test it)
- Change management: peer review, separation of duties, approval before prod deploy, emergency change process
- Vulnerability scanning cadence and remediation SLAs; annual third-party pen test with findings tracked
- Encryption at rest and in transit, key management
- Logging, monitoring, alerting; who responds
- Incident response plan **and** a tabletop or real exercise
- Backup + restore testing; BC/DR test (critical if Availability matters)
- Vendor/third-party risk management (the vendor reviewing its own subprocessors)
- Background checks, security training, risk assessment, board/management oversight (CC1–CC3)
- Data deletion/retention, customer data segregation (multi-tenant)

Missing key controls are findings even if every listed control passed.

## Section V — Other information
Unaudited. Management responses, roadmap claims, extra certifications listed here carry no assurance. Flag any place the vendor's sales material cites Section V content as audited.

## SOC 1
Covers internal control over financial reporting (ICFR), not security. Relevant only if the vendor affects the user's financials (payroll, billing). A SOC 1 offered in place of a SOC 2 for a security review is a scope mismatch.

## Authenticity
- Report should come from the vendor's trust portal or under NDA, not a public link.
- Check the auditor's letterhead, address, and signatory against the firm's public details.
- If anything looks off (formatting, impossible dates, firm unknown), recommend the user confirm with the audit firm directly that it issued the report. Fabricated and altered SOC reports exist.
