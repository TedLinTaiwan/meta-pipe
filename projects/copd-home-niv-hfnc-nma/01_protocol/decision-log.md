# Decision log

## 2026-12-19 — Stage 00 competitor scan
- Scan decision: PENDING_REVIEW (registries clean after adjudication; manual gates connected_rct_network / transitivity / substantive_novelty still open).
- First run UNKNOWN (PROSPERO truncated at 4,943 hits, COPD terms too broad); condition narrowed to hypercapnia-specific terms.
- Adjudicated `different` (title-level; PROSPERO record pages not readable from this environment): CRD420261448358, CRD42024602761 (acute exacerbation), CRD420261335613 (telemonitoring), CRD420251169778 (descriptive home-MV SR), CRD420261511847 (pairwise long-term NIV), CRD420261467071 (pairwise domiciliary HFNC), CRD42022372244, CRD42018038142 (stale), PMID:42184693 (pairwise HI vs LI NPPV, Nov 2026).
- TODO: re-read CRD420261511847, CRD420261467071 and PMID 42184693 full text for PICO/search overlap before registering the protocol.
- Preliminary analysis type: nma_candidate (nodes: NIV modes, HFNC, CPAP, oxygen/LTOT, standard care). Confirm after screening.
- Fixed by user: PubMed + Scopus; 2015-2026; English + Chinese; outcomes PaCO2 (MD), mortality and exacerbation (RR); CPAP and oxygen as separate nodes.
- Broad PubMed RCT query (home/stable COPD x NIV/HFNC/CPAP, 2015-2026): 44 hits, unscreened, includes acute-setting trials.

## 2026-12-19 — Stage 01 protocol (user: "run to the end")
- Competitor scan: GO after adjudications; gates set true on provisional title-level feasibility.
- User-fixed choices kept: CPAP and oxygen separate nodes; 2015-2026; English + Chinese; PubMed + Scopus.
- Registration: NOT registered (pipeline cannot register on user's behalf). Status set `not_registered`; must be disclosed in Methods and Limitations, or register on PROSPERO/OSF before Stage 02 if you want a prospective protocol.
- MIDs (PaCO2 3 mmHg; RR 0.80/1.25) are provisional and need clinician confirmation.
- Crossover handling: first-period data, otherwise paired analysis; no naive pooling.

## 2026-12-19 — Stages 02-07 (run-through; see 07_manuscript/manuscript_draft.md Limitations)
- Scopus: API returns 403 AUTHENTICATION_ERROR "Requestor configuration settings insufficient" from this cloud IP even for a trivial query; a valid institutional token/IP would be needed. Search ran PubMed-only. queries.txt still contains the unrun [scopus] query.
- PubMed: 345 records (complete). Fixed a repo bug in pubmed_fetch.py (Bookshelf AuthorList nesting) to finish the search.
- Screening: R1/R2 AI (claude CLI, haiku); kappa 0.847; 8 disagreements adjudicated by third (AI) reviewer; 24 to full text.
- Full-text: 8 RCTs eligible; CPAP candidate (Zheng 2022) excluded because population is obesity hypoventilation with obstructive airway disease; high-intensity NIV landmark RCTs fall before the 2015 limit.
- Analysis: netmeta unavailable (Rhdf5lib/Bioconductor unreachable) -> metafor::rma.mv. Primary = common-effect.
- Extraction notes: sign reversal in Braunlich 2019 verified; Nagata 2018 PaCO2 effect is -4.1 (the -5.1 in the abstract is transcutaneous CO2).
- ai_screen.py: a Reviewer 2 pass after a Reviewer 1 pass left Reviewer 1 columns empty on the first attempt (file state lost); Reviewer 1 rerun preserved Reviewer 2. Final file verified: both columns 345/345.
