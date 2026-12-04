# ADR-0003: The archive is daily Parquet files; retrieval runs in memory, with no vector database
Status: Accepted (2026-12-03)

## Context
The daily summary (milestone 2) uses retrieval: before writing, the pipeline finds past
articles related to today's stories, so the summary can give context ("in October the forecast
was a rebound; it did not happen"). Milestone 4 adds free questions over the archive. Both
need the history of articles with their embeddings. Scale per copy: about 200 articles a day,
about 70,000 a year, one user.

## Decision
Each daily run appends one Parquet file (a compressed, columnar table format) with the day's
articles, their duplicate group and their embeddings, on a `data` branch of the repository.
Retrieval loads the needed window (for example the last 30 days) into memory and computes
similarities directly. There is no vector database.

## Consequences
- About 90 MB of archive a year; years that grow too big can be compacted or moved to release
  assets.
- Retrieval over a year of data takes milliseconds in memory; this must be measured and the
  number recorded here when milestone 2 lands.
- The `data` branch keeps data commits out of the code history, and "Use this template" does
  not copy it by default, so a new user never inherits someone else's archive.
- In private mode the files are encrypted (ADR-0004); the pipeline decrypts them in memory.

## Alternatives considered
- A vector database (pgvector, Chroma, a hosted service): built for millions of documents or
  many concurrent users. Here it adds a server, a cost and an account for no measurable gain.
- JSON files: simpler to read by eye, but several times larger and slower to load.
- Keeping no archive: no retrieval, so no context in the summary and no questions later.
