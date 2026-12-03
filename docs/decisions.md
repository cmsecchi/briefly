# Decisions

One line per decision: date, the decision, and why. Newest last.

- 2026-12-03  Stack: a Python pipeline (uv) run daily by GitHub Actions, publishing a static
  HTML/JS page to GitHub Pages; no server, no database, no frontend framework. Why: the page only
  shows what the pipeline computed, so a framework adds nothing; Pages lives in the same GitHub
  account a user already has; a public repo gets Actions minutes for free.
- 2026-12-03  Self-hosted template: each user copies this repo ("Use this template") and gets
  their own pipeline and page. One copy serves several profiles, one page each. Profiles and
  topics live in a repository variable, not in a committed file, so a copy does not publish
  its owner's interests in its code.
- 2026-12-03  Sources: Google News RSS, one free-text search per topic. briefly shows the
  title, snippet, link and preview image, never the full article. Google's terms are checked
  before the first public release.
- 2026-12-03  Ranking and deduplication use embeddings from a small open-source multilingual
  model run inside Actions: no paid call per article. The model is chosen by comparing two or
  three on the labelled eval set. Duplicates also need a 48-hour window and shared named
  entities, so two different stories on one subject stay apart.
- 2026-12-03  Model calls only where judgment is needed: the daily summary (one call per
  profile per day, Claude Haiku by default, through the Batch API), the summary judge in CI,
  text-to-speech (milestone 3) and free questions (milestone 4).
- 2026-12-03  Archive: one Parquet file per day on a `data` branch. Retrieval for RAG loads it
  in memory; no vector database at this scale (about 70,000 articles a year). Re-measure if
  that changes.
- 2026-12-03  Private mode per profile: the page, the archive and the embeddings are encrypted
  (AES-GCM) with a passphrase stored as an Actions secret and decrypted in the browser. The demo
  profile stays unencrypted as the public demo.
- 2026-12-03  Evals are part of the product: precision@10 of the ranking against keyword and
  chronological baselines, a labelled-pairs set for deduplication, and (milestone 2) a summary
  judge calibrated against human grades. Eval sets use the public demo profile only.
- 2026-12-03  The page is bilingual (English and Spanish) with a toggle, defaulting to the
  browser language. Why: the repo and demo are public and international; the owner reads in
  Spanish.
