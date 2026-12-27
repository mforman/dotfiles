# Other assurance artifacts

## Bridge (gap) letter
Management-signed letter covering the time between SOC period end and now. **Unaudited.** Acceptable for up to ~3 months; beyond that ask when the next report lands. Check it's signed by an officer, references the right report and system, and discloses changes and incidents.

## ISO/IEC 27001
- Certificate alone is thin. Ask for the **Statement of Applicability (SoA)** and ideally the latest surveillance audit summary.
- Check: accredited CB (see auditor-due-diligence.md), certificate valid and verified on IAF CertSearch, version (27001:2022 — 2013 certificates expired Oct 2025), and **scope statement** — often limited to one office, one team, or "the ISMS supporting X".
- SoA: which Annex A controls are excluded and the justifications. Exclusions of access control, supplier relationships, secure development, or logging are significant.
- ISO 27001 certifies the management system exists; it does not test controls the way a SOC 2 Type II does. Don't treat it as equivalent.
- 27017/27018/27701 extensions: check they're on the same certificate scope.

## PCI DSS
- **AOC** (Attestation of Compliance) for service providers, current version (v4.0.x), signed within 12 months, by a listed QSA (or ISA for some Level 2 merchants). Check which services are listed in scope and whether the user's use is among them.
- **SAQ** = self-assessment. Lower assurance; note whether the vendor is eligible for an SAQ at their volume.
- Responsibility matrix: what PCI requirements the user still owns.
- Compensating controls and "not applicable" requirements listed in the AOC deserve a question.

## HITRUST
- e1 (1-year, foundational), i1 (1-year, leading practices), r2 (2-year, risk-based, most rigorous). Check which, the scope, and the certification date. A "HITRUST-ready" or self-assessment is not certification.

## CSA STAR
- Level 1 = self-assessment (CAIQ), no assurance beyond honesty. Level 2 = third-party (STAR Attestation via SOC 2, or STAR Certification via ISO). Verify on the CSA STAR Registry.

## Penetration test evidence
- Prefer the full report (or executive summary with findings table) over an attestation letter.
- Check: testing firm and independence, dates (within 12 months), scope (which apps, APIs, infra, authenticated vs unauthenticated, cloud config), methodology (OWASP, PTES), findings by severity, and **retest results**. Critical/high findings still open without a remediation date are a finding.
- "Pen test" that's an automated scan output, or a letter that lists no scope, is low value.

## Security questionnaires (SIG, CAIQ, VSAQ, custom)
- Unaudited self-attestation. Value comes from cross-checking against audited artifacts.
- Flag: copy-paste answers, "Yes" to everything, answers that contradict the SOC report or trust center, vague answers to specific questions (MFA, encryption, logging retention, subprocessors, data location, breach notification SLA).
- Note unanswered or "N/A" answers on applicable topics.

## Trust center / security page
- Check certificates listed are current and match documents provided.
- Subprocessor list vs SOC carve-outs — any customer-data subprocessor missing from the report is a gap.
- Status page history for availability-critical services.

## Insurance, policies, and DPAs
- Cyber insurance certificate: carrier, limits, expiry.
- Policies (IR, BC/DR, access control): check they're dated, versioned, and approved, and that they agree with the SOC description.
- DPA / security addendum: breach notification window, audit rights, subprocessor change notice, data deletion on termination — note gaps the user should negotiate.
