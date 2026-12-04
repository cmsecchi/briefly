# ADR-0004: Private mode encrypts the page and the archive, decrypted in the browser
Status: Accepted (2026-12-03)

## Context
GitHub Pages serves every page publicly, and the `data` branch of a public repository is
public too. A user's news reveals their interests. The same repository must also offer a public
demo for anyone to see, so making everything private is not an option.

## Decision
Each profile chooses public or private. For a private profile, the pipeline encrypts what it
publishes (the page data, the daily archive and the embeddings) with AES-GCM, using a key
derived from a passphrase stored as an Actions secret. The page asks for the passphrase once,
derives the same key and decrypts in the browser with the Web Crypto API, remembering it on
that device. The public demo profile stays unencrypted.

## Consequences
- Without the passphrase, the published page and the `data` branch are unreadable, even though
  both are public.
- The repository can stay public, so Actions minutes stay free.
- Losing the passphrase makes the encrypted archive unrecoverable; the install guide tells the
  user to keep it in a password manager.
- Every pipeline stage that publishes must go through one encryption step, and a test must fail
  if a private profile writes anything in clear (an invariant in AGENTS.md).

## Alternatives considered
- A private repository: still served publicly by Pages on personal plans, and Actions minutes
  become limited.
- A hosting service with access control (password-protected Vercel, Cloudflare Access): a
  second account, and in some cases a paid plan, for every user.
- A password check in JavaScript without encryption: anyone can read the files directly.
