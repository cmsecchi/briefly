# briefly

Your personal daily news brief: filtered by what you care about, summarised and read aloud.

briefly searches the news for the topics you choose, groups the same story told by many outlets,
ranks what is left by how close it is to your interests, and publishes a clean page every
morning. Later milestones add a written and spoken daily summary that remembers what it told you
before, a daily podcast, and questions over your own news archive.

**Status:** early development. Nothing to install yet.

## How it works (planned)

- Runs entirely in your own GitHub account: a daily GitHub Actions job builds the page and
  GitHub Pages serves it. No server, no database.
- Ranking and deduplication use a small open-source embedding model; no paid API per article.
- Optional AI summary: one model call per day, with your own API key.
- Optional private mode: your page and archive are encrypted with your passphrase.
- Every ranking and summary change is measured against a labelled evaluation set.

Design decisions and their reasons: [`docs/decisions.md`](docs/decisions.md), with the large
ones in [`docs/adr/`](docs/adr/). Visual reference:
[`docs/design/demo.html`](docs/design/demo.html) (fictional news).

## Roadmap

1. **My filtered daily:** topics, deduplicated stories with images and links, ranking by
   interest, votes, private mode, a ranking eval, and a 5-click install guide.
2. **Daily summary:** a written summary with context from past news (retrieval), read aloud by
   the browser, with a summary eval.
3. **Podcast:** a daily audio file with a natural voice.
4. **Ask your news:** questions over your archive, answered with citations.

## How this repo is built

Code is written by AI coding agents working from tickets (issues), reviewed by a second agent,
and merged by a person. The rules they follow are in [`AGENTS.md`](AGENTS.md).

## Licence

MIT. See [`LICENSE`](LICENSE).
