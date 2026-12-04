# ADR-0001: briefly runs in the user's GitHub account, with no server and no database
Status: Accepted (2026-12-03)

## Context
briefly is a personal tool that anyone should be able to run for free, and a public showcase.
The work happens once a day: collect news, group duplicates, rank, summarise, publish. Nobody
needs a live backend between runs. Every server or database added is a monthly bill, an
account to create and a thing to keep patched, for each user.

## Decision
Each user copies this repository ("Use this template"). A scheduled GitHub Actions workflow
runs the Python pipeline every morning and publishes a static HTML/JS page to GitHub Pages.
State lives in files in the repository (configuration in repository variables, the archive on
a `data` branch, see ADR-0003). One copy serves several profiles, one page each.

## Consequences
- Running briefly costs nothing on a public repository: Actions minutes and Pages are free.
- Installing it takes a GitHub account and about five clicks; no other service.
- Anything interactive happens in the browser (topics drawer, votes, reordering), with what
  the pipeline already computed. The browser cannot start a new search; a new topic is added
  in the repository's configuration and appears at the next run.
- Updates reach users through GitHub's "Sync fork" or a fresh copy; the install guide must
  explain it.
- A page on GitHub Pages is public; private mode (ADR-0004) covers that.

## Alternatives considered
- A hosted multi-user app (login, database, server): the most product-like, but costs money
  per user, adds authentication and puts other people's data under GDPR. Out of proportion.
- Next.js on Vercel: a second account for every user, and its free plan also serves production
  publicly. The page is simple enough to need no framework.
- Keeping each user's profile only in the browser over one shared news pool: no install, but
  the pool must be generic, so niche topics find nothing, and summaries cannot be personal.
