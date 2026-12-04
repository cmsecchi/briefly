# ADR-0002: Ranking and deduplication use local embeddings, not a model call per article
Status: Accepted (2026-12-03)

## Context
A profile collects a few hundred articles a day. The pipeline must find the same story told by
many outlets in different words, and rank stories by closeness to the user's topics. The
private v1 that preceded briefly asked a large language model about every article: accurate,
but the cost grows with every article and every profile.

## Decision
Every article (title and snippet) becomes an embedding, a list of numbers that places texts
with similar meaning close together, computed by a small open-source multilingual model that
runs inside the Actions job. Duplicates are articles whose embeddings are close, published
within 48 hours of each other and sharing named entities. Affinity is the closeness between an
article and the profile's topics, adjusted by the user's votes. Embeddings are cached by
article URL, so an article is never embedded twice.

## Consequences
- No paid call per article: the daily cost of ranking is zero whatever the volume.
- The model, the text it reads and the thresholds are chosen by measurement, never by taste:
  two or three candidate models are compared on the labelled eval sets (precision@10 for
  ranking against keyword and chronological baselines; a labelled-pairs set for duplicates).
- A language model is called only where judgment is needed: the daily summary (milestone 2),
  and possibly a tie-break for ambiguous duplicate pairs if the eval shows it pays off.
- The model is downloaded once and cached between runs.

## Alternatives considered
- A model call per article (the v1): highest cost, and it grows with volume and profiles.
- A hosted embeddings API: a second paid provider and key for every user, for quality the
  local model may already reach; revisit only if the eval says so.
- Keyword matching: free, but misses the same story in different words. It stays as the
  baseline the eval beats.
