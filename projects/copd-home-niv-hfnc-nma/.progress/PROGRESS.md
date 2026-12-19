# Pipeline progress — copd-home-niv-hfnc-nma

_Snapshot written by tooling/hooks/pipeline-progress.sh at 2026-12-19T11:11:33Z (session `b2400f0d`)._

| Stage | What it holds | Done | Files |
|---|---|---|---|
| 01_protocol | Protocol, PICO, eligibility | ✅ | 11 |
| 02_search | Database queries, .bib results | ✅ | 5 |
| 03_screening | Title/abstract dual review | ✅ | 4 |
| 04_fulltext | PDFs, full-text eligibility | ✅ | 1 |
| 05_extraction | Extraction database | ✅ | 4 |
| 06_analysis | R scripts, figures, tables | ✅ | 12 |
| 07_manuscript | Quarto manuscript | ✅ | 2 |
| 08_reviews | GRADE, risk of bias | ⬜ | 0 |
| 09_qa | QA, checklists, readiness | ✅ | 1 |

**Figures produced:** 4

**Analysis type:**

```
analysis_type:
  preliminary: nma_candidate
  confirmed: nma
  confirmation_stage: "05_extraction"
```

## Latest stage detail

```
warning: The `UV_NATIVE_TLS` environment variable is deprecated and will be removed in a future release. Use `UV_SYSTEM_CERTS` instead.

============================================================
📊 PROJECT STATUS: copd-home-niv-hfnc-nma
============================================================

📁 Location: /home/user/meta-pipe/projects/copd-home-niv-hfnc-nma
⏰ Checked: 2026-12-19T11:11:33.922099Z
✅ Completion: 55%
🎯 Current Stage: 04_fulltext
➡️  Next Action: Complete 04_fulltext (Full-text Retrieval & Screening)

────────────────────────────────────────────────────────────
STAGE PROGRESS:
────────────────────────────────────────────────────────────

✅ 01_protocol - Protocol Development

✅ 02_search - Literature Search

✅ 03_screening - Title/Abstract Screening

🔄 04_fulltext - Full-text Retrieval & Screening

🔄 05_extraction - Data Extraction

✅ 06_analysis - Meta-Analysis

🔄 07_manuscript - Manuscript Assembly

🔄 08_reviews - GRADE Assessment

✅ 09_qa - Quality Assurance

────────────────────────────────────────────────────────────


```
