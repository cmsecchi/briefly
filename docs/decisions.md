# Decisions

Design decisions that still bind, one row each, newest last. A changed decision gets a new row
that names the one it replaces. A large decision that is hard to undo also gets an ADR in
`docs/adr/` (context, decision, consequences, alternatives); its row links to it.

| Date | Decision | Why | ADR |
|---|---|---|---|
| 2026-12-03 | Stack: a Python pipeline (uv) run daily by GitHub Actions, publishing a static HTML/JS page to GitHub Pages. No server, no database, no frontend framework. | Free to run, nothing to host, and anyone can copy it. | [0001](adr/0001-serverless-pipeline-on-github.md) |
| 2026-12-03 | Self-hosted template: each user copies the repo; one copy serves several profiles, one page each. Profiles and topics live in a repository variable, not in a committed file. | A public repo must never hold a user's interests. | [0001](adr/0001-serverless-pipeline-on-github.md) |
| 2026-12-03 | Sources: Google News RSS, one free-text search per topic. briefly shows title, snippet, link and preview image, never the full article. | Any outlet without scraping or paid APIs. Google's terms are checked before the first public release. | |
| 2026-12-03 | Ranking and deduplication use local open-source embeddings. A model is called only for the daily summary (Claude Haiku by default, Batch API), the summary judge, text-to-speech and questions. | Deterministic first; keeps API cost near zero. | [0002](adr/0002-local-embeddings-for-ranking-and-dedup.md) |
| 2026-12-03 | Archive: one Parquet file per day on a `data` branch; retrieval in memory, no vector database. | A few thousand articles fit in memory; nothing to host. | [0003](adr/0003-archive-in-parquet-no-vector-database.md) |
| 2026-12-03 | Private mode per profile: page, archive and embeddings encrypted with AES-GCM, decrypted in the browser. The demo profile stays public. | Private reading in a public repo, without a second repo or a server. | [0004](adr/0004-private-mode-with-browser-encryption.md) |
| 2026-12-03 | Evals are part of the product: precision@10 against keyword and chronological baselines, labelled duplicate pairs, and (milestone 2) a summary judge calibrated against human grades. Eval sets use the public demo profile only. | Ranking quality must be measured, not assumed. | |
| 2026-12-03 | The page is bilingual (English and Spanish) with a toggle, defaulting to the browser language. | The repo and demo are public and international, and many readers prefer Spanish. | |
