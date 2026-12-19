# Home noninvasive ventilation modes and domiciliary high-flow nasal cannula for chronic hypercapnic COPD: a network meta-analysis (preliminary draft)

> **Status: preliminary draft produced by an AI-assisted pipeline. Single-reviewer extraction, PubMed-only search, not registered, not peer-reviewed. Not for submission without the verification steps listed under Limitations.**

## Abstract
**Background.** Home ventilatory support and domiciliary high-flow nasal cannula (HFNC) are used in chronic hypercapnic COPD, but the relative effects of NIV modes, HFNC, CPAP and oxygen alone have not been compared in a single network.
**Methods.** PubMed was searched (2015–2026; English/Chinese) on 2026-12-19. Two AI reviewers screened 345 records independently (κ = 0.85); conflicts were adjudicated. Eight RCTs were eligible; five contributed PaCO2 data and four contributed mortality data. A contrast-based frequentist network meta-analysis (reference: long-term oxygen therapy, LTOT) was fitted with `metafor::rma.mv`.
**Results.** Versus LTOT, daytime PaCO2 fell by 3.2 mmHg with HFNC (95% CI −4.7 to −1.7), 4.7 mmHg with NIV (−6.9 to −2.6) and 6.4 mmHg with AVAPS (−10.9 to −2.0; one high-risk trial). HFNC and NIV did not differ clearly (NIV lowered PaCO2 1.5 mmHg more; 95% CI −0.1 to 3.2 in favour of NIV). Mortality did not differ (NIV vs LTOT RR 0.85, 0.49–1.47; HFNC 0.98, 0.14–6.66). No eligible RCT evaluated CPAP in COPD. Certainty was low to very low.
**Conclusions.** HFNC, NIV and AVAPS each reduce PaCO2 relative to oxygen alone; evidence on clinical outcomes is too sparse to rank treatments.

## Methods
Protocol and decisions: `01_protocol/`. Competitor scan: no existing NMA found; pairwise reviews registered/published are listed in `decision-log.md`. Eligibility: adults with stable chronic hypercapnic COPD at home, RCTs, ≥4 weeks of home treatment; nodes: fixed-pressure NIV, AVAPS/other modes, high-intensity NIV, HFNC, CPAP, LTOT, standard care. Screening: two independent AI reviewers (Claude CLI backend) with adjudication by a third AI reviewer; extraction: single AI reviewer from PMC full text or abstract with source locations in `05_extraction/`. Risk of bias: RoB 2, preliminary. Effect measures: PaCO2 mean difference; mortality risk ratio (0.5 continuity correction for zero cells). Network model: common-effect, with a random-effects sensitivity model (τ² = 0 at REML; not estimable with 1–2 trials per contrast). Inconsistency: direct vs indirect comparison for the HFNC–NIV–LTOT loop.
Data handling: Crossover trial effects as reported (Nagata 2018, Bräunlich 2019); Zhou 2017 SE implied by the reported P value because the reported ± values were inconsistent with it; Assiut 2020 effect from post-treatment means (the reported treatment effect contradicted its own table); Bräunlich 2019 sign reversed to HFNC minus NIV (verified against the paper's Table 2).

## Results
Records: 345 (PubMed); 24 advanced to full text; 8 RCTs eligible (`04_fulltext/fulltext-eligibility.csv`). Reviewer agreement κ = 0.847 (97.7%). Network: PaCO2 — 4 nodes, 5 trials, loop HFNC–NIV–LTOT; mortality — 4 nodes, 4 trials, no loops. League tables: `06_analysis/results/`. Direct vs indirect difference in the loop: 1.6 mmHg (SE 3.1; p = 0.60; underpowered). Leave-one-out analyses kept all point estimates negative (HFNC −2.6 to −4.2; NIV −4.2 to −6.1).
Figures: `06_analysis/figures/` (network graphs and forest plots).

## Discussion
HFNC lowers PaCO2 by a modest amount compared with oxygen alone and may be a reasonable alternative when NIV is not tolerated, but the HFNC–NIV comparison rests on one crossover trial. NIV estimates are anchored by one direct trial with internally inconsistent statistics, plus indirect evidence. Mortality and exacerbation conclusions are not possible with current data.

## Limitations
1. **PubMed only** (Scopus mandatory per protocol but blocked: API key lacked entitlement from this environment — HTTP 403). Embase, Cochrane CENTRAL, CNKI not searched; Chinese-language trials are likely under-ascertained.
2. **Not registered** (no PROSPERO/OSF record).
3. **No second human reviewer** at any stage; AI extraction not double-checked; RoB preliminary.
4. 2015 date limit excludes landmark high-intensity NIV trials (Dreher 2010; Köhnlein 2014); the high-intensity NIV node is empty.
5. CPAP node empty; separate "standard care" node connected to LTOT only through NIV.
6. Small network (5 PaCO2 trials); τ² not estimable; effects pooled across different time points (6 weeks to 6 months) and across post-exacerbation vs stable populations (Murphy, Ostergaard).
7. `netmeta` could not be installed (Bioconductor dependency); `metafor::rma.mv` used.
8. Provisional MIDs need clinician confirmation.
