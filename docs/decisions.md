# Decisions

Design decisions that still bind, one line each, newest last. Format:
`YYYY-MM-DD  decision. Reason.` A changed decision gets a new line that names the one it replaces.
A large decision that is hard to undo also gets an ADR in `docs/adr/` (context, decision,
consequences, alternatives); its line points to it.

2026-12-03  Stack: a Python pipeline (uv) run daily by GitHub Actions, publishing a static HTML/JS page to GitHub Pages; no server, no database, no frontend framework. See ADR-0001.
2026-12-03  Self-hosted template: each user copies the repo; one copy serves several profiles, one page each; profiles and topics live in a repository variable, not in a committed file. See ADR-0001.
2026-12-03  Sources: Google News RSS, one free-text search per topic. briefly shows title, snippet, link and preview image, never the full article. Google's terms are checked before the first public release.
2026-12-03  Ranking and deduplication use local open-source embeddings; a model is called only for the daily summary (Claude Haiku by default, Batch API), the summary judge, text-to-speech and questions. See ADR-0002.
2026-12-03  Archive: one Parquet file per day on a `data` branch; retrieval in memory, no vector database. See ADR-0003.
2026-12-03  Private mode per profile: page, archive and embeddings encrypted with AES-GCM, decrypted in the browser; the demo profile stays public. See ADR-0004.
2026-12-03  Evals are part of the product: precision@10 against keyword and chronological baselines, labelled duplicate pairs, and (milestone 2) a summary judge calibrated against human grades. Eval sets use the public demo profile only.
2026-12-03  The page is bilingual (English and Spanish) with a toggle, defaulting to the browser language. The repo and demo are public and international, and many readers prefer Spanish.
