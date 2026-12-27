# Finding triage

Adapted from the `triage` skill in anthropics/defending-code-reference-harness. Four jobs, in order: normalize, deduplicate, verify, rank. Keep "this is real" separate from "this is serious": confirming a finding must not inflate its severity.

## 1. Normalize
Give every candidate finding an id (f001, f002, …) with: source document + page, category (scope, auditor, testing, exception, missing control, disclosure, CUEC), claim, evidence quote, and what's missing. Pull what's present; never guess what's absent. A finding you can't tie to a page or external source is `unlocatable`: drop it, or list it as a vendor question.

## 2. Deduplicate by root cause
Two findings are duplicates if **fixing one would also fix the other**. Keep the one with the best evidence as canonical; list the others as absorbed.

- DUPLICATE: an offboarding exception plus a stale-access review exception that both come from manual deprovisioning; the same carved-out subprocessor flagged in the SOC report and the trust center; a missing pen test noted in the SOC report and in the questionnaire.
- DISTINCT: two exceptions in the same control family with separate causes (MFA gap on VPN vs. missing approval on changes); the same subprocessor missing from two separate in-scope products.

## 3. Verify: try to refute each finding
Take the stance that the finding is **wrong**, then try to prove it. In order:
1. Re-read the cited page in context: the control description, the test, the result, and any footnote.
2. Look for compensating evidence elsewhere: another control covering the same risk, a subservice report the user already has, a later bridge letter, remediation evidence the vendor supplied.
3. Check relevance: does it touch the service, data, and region the user actually uses?
4. Stress-test the compensating evidence. Was it tested, or only described? Does it cover the whole audit period?

**Drop rules.** Drop a finding if any of these apply, and cite the rule number:
1. The service or component is outside what the user buys or uses.
2. The risk falls on a CUEC the user already performs (it moves to "our obligations").
3. A tested control elsewhere in the report fully covers the risk.
4. An exception was remediated and the remediation was **retested by the auditor** in the period.
5. The issue is documentation hygiene with no plausible path to the user's data or service.
6. The "missing" control is actually present under different wording (cite where).
7. It only restates a Section V management claim and adds nothing.

Verdicts: `confirmed`, `dropped` (rule or reason), or `needs_vendor_evidence` (only the vendor can settle it; this becomes a follow-up question). `needs_vendor_evidence` must not be the default. Give each finding a confidence score from 0 to 10.

For High candidates, or when the vendor is critical, get a second opinion. Spawn a fresh `general-purpose` agent (not a fork), give it only the path to the report text in the project's `extracted/` folder and the finding's claim, and ask it to refute the finding. Disagreement goes to `needs_vendor_evidence`. The report text stays local, so this doesn't breach the NDA.

## 4. Rank confirmed findings

Findings fall into two classes. Rank each class separately and list Reliance findings first.

### Reliance findings
These undermine trust in the whole artifact rather than in one control: a non-credible auditor (Tier 3–4), a qualified or adverse opinion, the user's service outside the system boundary, a stale period with no bridge letter, signs of fabrication, or an independence conflict.
- **HIGH**: the report can't be relied on for this service at all (Tier 4 auditor, service out of scope, adverse opinion or disclaimer, suspected fabrication).
- **MEDIUM**: reliance holds only with conditions (Tier 3 auditor with thin testing, qualified opinion in an area that matters, a period more than 12 months old).
- **LOW**: reduces confidence but leaves the report usable.

### Control findings
Rank by **how many things must go wrong** before the user's data or service is harmed.

Step 1: list the preconditions, i.e. the other failures or positions needed to exploit the gap, and the minimum access level needed:
- `external_unauthenticated`: anyone on the internet, or a phished credential with no MFA
- `vendor_insider_or_authenticated`: vendor staff, a contractor, or a tenant user
- `requires_other_control_failures`: only works if another tested control also fails
- `no_plausible_path`: theoretical

Step 2: score each column below and take the **lower** result:

| Preconditions | Access level | Severity |
|---|---|---|
| 0 | external_unauthenticated | HIGH |
| 1–2 | vendor_insider_or_authenticated | MEDIUM |
| 3+ | requires_other_control_failures / no_plausible_path | LOW |

If the list has 3 or more preconditions, HIGH is almost certainly wrong.

Step 3, relevance boost: raise the severity by **one step at most** when the finding hits the user's sensitive data type (PHI, card data, credentials, source code) or a service the user rates critical.

Step 4: give each finding a status of `open` (unremediated or unverified), `mitigated` (a tested compensating control reduces it; name the control), or `needs_vendor_evidence`.

Step 5: sort within each class by severity, then confidence (descending), then whether the issue repeated from the prior period.

## Output
Each confirmed finding: id, class, severity, status, confidence, preconditions, access level, whether the relevance boost applied, evidence (page), why it matters, and the absorbed duplicates.

List every dropped finding in a **Dropped** table with its id, claim, and the drop rule or reason, so the user can see every rejection.
