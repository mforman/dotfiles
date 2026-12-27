---
name: vendor-security-review
description: Review vendor / third-party security assurance documents — SOC 2 (Type I/II), SOC 1, SOC 3, bridge letters, ISO 27001 certificates and SoAs, PCI AOCs, HITRUST, CSA STAR, pen test letters, and security questionnaires (SIG, CAIQ, custom). Researches the audit firm or certification body to judge how credible the attestation is, and hunts for shortcuts, scope gaps, and thin testing. Use when the user shares or mentions a SOC report, vendor security package, trust center download, third-party risk assessment, vendor due diligence, or asks "is this vendor's SOC 2 any good?"
---

# Vendor security review

Goal: tell the user whether a vendor's assurance package actually covers the service they buy, whether the auditor is credible, and what the vendor glossed over. Be skeptical: a clean opinion is the start of the review, not the end.

## Confidentiality

SOC reports and most vendor packages are under NDA. Never upload or paste report content into external services (web searches, pastebins, third-party tools). Searching public information about the **auditor firm** and the **vendor's public security history** is fine; quoting report text in a search is not.

## Working files

Do **not** use the session scratchpad (or `/tmp`) for any part of this work. Store everything in the project directory, the session's working directory, so the review can be audited and picked up again later:

```
<project>/<vendor-slug>/
  extracted/     # text pulled from PDFs, one file per document
  research/      # auditor and vendor research notes, with source URLs and dates checked
  findings.md    # triage working file (f001…, verdicts, drop reasons)
  review.md      # final assessment
```

Keep helper scripts out of `extracted/`, and pass file paths to them as arguments. If the project is a git repo, don't commit NDA material unless the user says to.

## Workflow

### 1. Intake
- Extract text from PDFs (load the `anthropic-skills:pdf` skill; `pdftotext` is not installed, use `pypdf`/`pdfplumber` via `uv run --with`).
- Inventory every document: type, issuer, period/date, scope. Ask the user (only if not obvious) what service they buy from the vendor, what data the vendor will hold (PII, PHI, card data, credentials, source code), and how critical it is. Scope judgments depend on this.

### 2. Review each artifact
- SOC 2 / SOC 1 / SOC 3: follow `references/soc-report-checklist.md` section by section. This is the core of the review.
- ISO 27001, PCI, HITRUST, CSA STAR, pen tests, questionnaires, bridge letters: `references/other-artifacts.md`.
- Record page numbers for every finding so the user can verify.

### 3. Research the auditor
Follow `references/auditor-due-diligence.md`. Use WebSearch (send the independent searches in one turn) and the `web-fetch` agent for registry pages. Verify license, peer review, independence, and reputation; place the firm on the credibility scale. If a registry can't be reached, say so — don't infer a pass.

### 4. Hunt for shortcuts
Run the red-flag list in `references/shortcuts-and-red-flags.md` against everything gathered. Note both what is present (weak tests, exceptions) and what is absent (controls that should exist but aren't described or tested).

### 5. Vendor's public record
Search for breaches, incidents, regulatory actions, and status-page history for the vendor in the last ~3 years. Compare to the report: a breach during the audit period with no related exception or mention is a major finding.

### 6. Triage findings
Run every candidate finding from steps 2–5 through `references/finding-triage.md`: dedupe by root cause, try to refute each one, then rank. Reliance findings come first; control findings are ranked by preconditions × access level.

### 7. Write the assessment
Use the output format below. Draft follow-up questions the user can send the vendor (from `references/follow-up-questions.md`, tailored — never a generic dump).

## Output format

```
# <Vendor> — security assurance review (<date>)

**Verdict:** Acceptable | Acceptable with follow-ups | Insufficient — <one line why>
**Residual risk:** Low | Medium | High (given <data/criticality>)

## Documents reviewed
| Document | Issuer | Period / date | Opinion / status |

## Auditor assessment
Firm, license status (state, verified where), peer review result + date, independence concerns,
credibility tier (see auditor-due-diligence.md), notable findings from research. Cite sources.

## Scope and coverage
Does the boundary cover the service we buy? TSCs included vs needed. Period/staleness.
Carve-outs and whether their reports were obtained. CUECs we must own.

## Findings
### Reliance
| # | Severity | Finding | Evidence | Confidence | Why it matters |
### Control
| # | Severity | Status | Finding | Preconditions / access | Evidence (page) | Confidence |
Sorted per finding-triage.md. Note absorbed duplicates under the canonical finding.

## Dropped
| # | Claim | Drop rule / reason |

## What we must do (CUECs and our side)
## Follow-up questions for the vendor
## Recommended conditions (contract clauses, compensating controls, re-review date)
```

Verdict follows from the triage: any confirmed HIGH Reliance finding → Insufficient; HIGH Control findings left `open` → at best Acceptable with follow-ups.

Be direct about uncertainty: separate what the report says, what you verified externally, and what you are inferring.
