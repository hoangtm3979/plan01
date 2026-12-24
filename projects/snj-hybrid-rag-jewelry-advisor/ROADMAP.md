# SNJ Intelligent Commerce — Product Growth & Customer Intelligence
Baseline: 2026-12-24. Extend existing retrieval project rather than replace it.

## Evidence inventory
Existing lexical retrieval, constraint parser, synthetic catalog, notebooks and tests. README reports 12 passing tests and six demo cases; not rerun in this audit. Dense retrieval, live WooCommerce and generation are not established by the shared default demo.

| Priority | Work | Acceptance |
|---|---|---|
| P0 | Catalog and event contracts | Unique IDs, consent-aware GA4 events, order reconciliation |
| P0 | Funnel and acquisition | SQL metrics with denominators and data quality checks |
| P1 | Search evaluation | Held-out judgments, BM25/lexical baseline, MRR/NDCG, constraint violations |
| P1 | Cohort and customer value | Mature cohorts, repeat purchase, contribution LTV |
| P1 | Recommendation | Popularity baseline, content similarity, temporal evaluation |
| P2 | Experimentation and CRM | Power/MDE, guardrails, incrementality; no underpowered claims |
| P2 | Chatbot and deployment | Grounded answers, latency, abstention, monitoring |

## Delivery contract
Business question → metric contract → data validation → baseline → analysis → recommendation → human approval → outcome evaluation.
Every release requires reproducible tests, English documentation, data provenance, limitations and a decision journal. No employer records, customer identifiers, credentials or confidential commercial figures in public artifacts. Synthetic results are not business outcomes.
