# 1017. The documentation toolchain's pin is the commit docs.yml names

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** NCode.PropertyBag maintainers
- **Amends:** 1007

## Context

ADR-1007's Decision names the NCodeGroup/docs release the site is pinned to, a version that is out of date as soon as
the pin moves, since ADR-1007 takes each release the day it is published. The pin is a full commit SHA in
`.github/workflows/docs.yml`, with its tag in a comment, and Dependabot moves it.

## Decision

**The NCodeGroup/docs release the site builds with is the one `.github/workflows/docs.yml` pins; no decision record
names it.**

1. ADR-1007's sentence "The pin is v0.15.2" no longer decides anything: `docs.yml`'s `uses:` line, a full commit SHA
   with its tag in a comment, is the one record of the version.
2. The rest of ADR-1007 holds as written.
3. A record that needs a toolchain version as evidence, such as the release a feature arrived in, names it as that, with
   the date it was read, never as the current pin.

## Options considered

- Edit ADR-1007's sentence. Rejected: `docs/decisions/README.md` allows no edit of an accepted record beyond its
  status line, a typo or a broken link.
- A record per pin move. Rejected: churn, with releases several times a day.
- Name the pin's place, not its version (chosen).

## Consequences

- A pin move changes `docs.yml` and, for this site, `build/site.mjs` (ADR-1016), and no decision record.
- ADR-1007 reads with this record beside it.

## References

- [ADR-1007](1007-ncodegroup-docs-releases-are-taken-without-a-cooldown-during-the-build-out.md):
  NCodeGroup/docs releases are taken without a cooldown during the build-out
- [ADR-1016](1016-the-documentation-site-is-laid-out-on-the-toolchains-library-master-page.md):
  The documentation site is laid out on the toolchain's library master page
- `.github/workflows/docs.yml`
- [#106](https://github.com/NCodeGroup/PropertyBag/issues/106)
