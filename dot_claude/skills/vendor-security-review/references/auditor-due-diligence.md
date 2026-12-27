# Auditor due diligence

The value of an attestation is the credibility of whoever signed it. Research the firm every time; record sources and dates checked.

## SOC reports (CPA firms)

Run these searches in parallel, then fetch registry pages with the `web-fetch` agent.

1. **License.** SOC reports must be issued by a CPA firm licensed in a US state. Check the firm (and signing partner if named) on CPAverify (cpaverify.org, NASBA) or the relevant state board of accountancy. Note state, license status, expiry, any disciplinary history. Firms outside the US must work through a licensed US CPA firm — find which one signed.
2. **Peer review.** AICPA member firms performing attest engagements must undergo peer review every 3 years, and SOC engagements are "must-select" in system reviews. Search the AICPA Peer Review public file (search "AICPA peer review public file search" for the current URL). Record rating: *pass*, *pass with deficiencies*, or *fail*, the review date, and the reviewing firm. No public record, fail, or pass-with-deficiencies mentioning attest/SOC work is a High finding.
3. **PCAOB.** Registration (pcaobus.org firm search) isn't required for SOC work but indicates scale and oversight; check for inspection deficiencies or settled disciplinary orders.
4. **Enforcement and litigation.** Search the firm name with: "state board" disciplinary, SEC order, PCAOB settled, lawsuit, "SOC 2" fraud/fake/fabricated, complaint. Search news from the last 3 years.
5. **Practice substance.**
   - How long the firm has done SOC work; size of the attest/IT audit team; named partners with CPA + CISA/CISSP/CISM.
   - Real office address and people (LinkedIn headcount), domain age, whether the website is mostly marketing.
   - Marketing claims: "SOC 2 in 2 weeks", fixed low price, "guaranteed pass", fully remote/"platform-native" audits with no auditor walkthroughs. These signal compressed fieldwork.
   - Partnerships with compliance-automation platforms (Vanta, Drata, Secureframe, Sprinto, Thoropass, etc.). Not bad in itself; note if the firm appears to be the platform's default low-cost option or is affiliated with the platform (Thoropass, for example, bundles platform and audit). Evidence collected via a platform integration can be fine, but check the report shows the auditor did more than read platform screenshots.
   - Offshore fieldwork: allowed, but note it, and note whether the US partner reviewed and signed.
6. **Independence.** Did the same firm (or an affiliate) provide readiness, implementation, vCISO, or policy-writing services to this vendor? Auditing your own work is an independence violation under AICPA rules. Check the vendor's website, press releases, and case studies on the firm's site.
7. **Consistency.** Signatory city/state matches a real office; firm name on the report matches the licensed entity exactly; same auditor as prior years (sudden switches to a cheaper firm after exceptions are worth asking about).

## Credibility tiers

Place the firm on this scale and explain why. Base it on evidence gathered, not on name recognition alone.

| Tier | Profile | Reliance |
|---|---|---|
| 1 | Big Four or large national firm with a dedicated SOC/IT assurance practice; clean peer review; PCAOB-registered | Full reliance on testing, still review scope and exceptions |
| 2 | Established specialist attestation firm or regional CPA firm; years of SOC work; credentialed IT auditors; clean peer review | Generally reliable; scrutinise sample sizes and test methods |
| 3 | Small or newer firm, high volume, low price, platform-driven, limited public footprint; peer review clean but thin | Read Section IV line by line; expect to need follow-ups and compensating evidence |
| 4 | Unlicensed, no peer review record, peer review fail, enforcement history, independence conflict, or unverifiable | Do not rely; treat the vendor as unaudited |

Tier 3 is common for startups and isn't automatically disqualifying — the report's Section IV quality decides. A Tier 1 firm with a narrow scope can still be insufficient.

## ISO 27001 certification bodies
- Certificate must come from a certification body accredited by an IAF member accreditation body (ANAB, UKAS, DAkkS, JAS-ANZ, etc.). Check the CB on the accreditation body's directory.
- Verify the certificate itself on IAF CertSearch (iafcertsearch.org) or the CB's own register: number, status, scope, expiry.
- Unaccredited "certification" mills issue ISO certificates with no meaningful audit — a non-accredited CB is Tier 4.
- Same CB providing consultancy to the vendor is an independence conflict.

## PCI DSS
- AOC signed by a QSA company listed on the PCI SSC site (pcisecuritystandards.org, Qualified Security Assessors list), with the individual QSA named. Check the company isn't in remediation status.
- A self-assessed SAQ has no independent assessor — treat as a questionnaire.

## HITRUST
- Assessor must be an authorized HITRUST External Assessor; certification is issued by HITRUST, not the assessor. Verify the certificate/letter via HITRUST.

## Pen test firms
- Look for credentialed testers (OSCP, OSCE, GXPN, CREST), a published methodology, and an established track record. A "pen test" from a vulnerability-scanner vendor or the vendor's own staff is not independent testing.
