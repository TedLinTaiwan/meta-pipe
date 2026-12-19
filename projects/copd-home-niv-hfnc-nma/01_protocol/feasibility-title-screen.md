# Stage 00 feasibility: title-level screen of the broad PubMed RCT query (2026-12-19)

Query: home/stable COPD x NIV/HFNC/CPAP/AVAPS, RCT, 2015-2026 -> 44 hits. Titles only (single reviewer, AI-assisted); abstracts NOT read. Indicative, not a screening result.

## Likely eligible (home/stable chronic hypercapnic COPD, >=1 node)
| PMID | Year | Comparison (from title) | Edge |
|---|---|---|---|
| 28528348 | 2017 | Home NIV + O2 vs O2 alone, after AECOPD (HOT-HMV) | NIV - oxygen |
| 29283682 | 2018 | Domiciliary HFNC vs LTOT, stable hypercapnic COPD, crossover | HFNC - oxygen |
| 35771533 | 2022 | Home HFNC, stable hypercapnic COPD | HFNC - oxygen/usual care |
| 31308647 | 2019 | Nasal high-flow vs NIV, chronic hypercapnic COPD | HFNC - NIV |
| 31083777 | 2019 | Nasal high-flow vs NIV, chronic respiratory failure, crossover | HFNC - NIV |
| 26867542 | 2016 | Home NIV vs standard care after NIV-treated exacerbation | NIV - standard care |
| 28490871 | 2017 | Home NPPV with built-in software vs conventional | NIV mode - NIV mode |
| 34196380 | 2021 | Auto-EPAP vs fixed-EPAP iVAPS, COPD hypercapnic | NIV mode - NIV mode |
| 32143652 | 2020 | AVAPS, QoL, COPD chronic hypercapnic failure | AVAPS - (NIV/control) |

## Possible (read abstract; mixed population, short crossover or co-intervention)
31484786 (home vs hospital NIV initiation; same intervention, likely not a node contrast), 28958052, 31012225, 41885563 (mixed chronic respiratory failure, mode comparisons), 34170241 (CPAP vs bilevel, obesity + obstructive airway disease, the only CPAP candidate), 28464911, 28138234, 33208164 (physiological crossovers of NIV settings), 27888995, 33902562, 40259286, 33092618, 39762067, 33208303 (post-hoc of 29283682, companion report, not independent).

## Excluded at title level
Acute exacerbation or inpatient (28679605, 25654366, 32293463), other populations or procedures (41949866, 39968686, 35725863, 30650418), strategy/behavioural/telemonitoring (27018995, 40169180, 28166828, 35149638), acute exercise or physiology (26263033, 28940820, 34941043, 34261072, 29368599, 28104830, 39883488, 35484186, 25849109, 27578574).

## Provisional reading of the gates (not set in candidates.yaml)
- **Connected network:** plausible for oxygen/standard care - fixed NIV - HFNC, and NIV mode contrasts. Thin: roughly 9 likely RCTs, mostly 1-2 per edge.
- **CPAP:** essentially unconnected (one mixed-population trial); expect to merge or drop the node, or report it as disconnected.
- **High-intensity vs low-intensity NIV:** the key trials (Dreher 2010, Kohnlein 2014) predate the 2015 limit; with 2015-2026 the NIV-intensity branch is almost empty. Consider extending the date limit for NIV or using the Kohnlein/Dreher-era trials as a sensitivity set.
- **Search gaps:** query had no oxygen-only terms and no Scopus or Chinese-language sources, so counts will rise.
- **Novelty:** no existing NMA found linking HFNC with NIV modes; pairwise reviews cover parts (see decision-log).
