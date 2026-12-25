# 1016. The documentation site is laid out on the toolchain's library master page

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** NCode.PropertyBag maintainers
- **Amends:** 1005
- **Amended by:** 1019

## Context

NCodeGroup/docs v0.23.0 lays a library's site out on its library master page (its ADR-1024, ADR-1025 and ADR-1026): it
draws the landing page's hero, the badges, the "Find your situation" list and the API map cards, checks the navigation's
shape, and fails a build whose `_components/` holds a file named like a part it ships. ADR-1005 rule 5 keeps Node.js
code out of this repository, and the toolchain ships a launcher, `fixture/build/site.mjs`, that a library copies (its
ADR-1016).

## Decision

**The documentation site takes the toolchain's library master page, and its launcher is the one Node.js file in this
repository.**

1. The site takes the library master page: `site.config.json` names the package (`NCode.PropertyBag`, Codecov coverage,
   OpenSSF Best Practices project 16954) and keeps the navigation's shape.
2. `index.mdx` writes only the hero's headline, line and two keys and the sections `CONTRACT.md` allows, in its order.
3. Pages import `ApiMap`, `Badges`, `Pitfalls` and `Situations` from `@ncodegroup/docs/components`, and `_components/`
   holds only `data/api-map.json` and components this site alone has.
4. `build/site.mjs` is the toolchain's `fixture/build/site.mjs`, byte for byte, the one Node.js file here, amending
   ADR-1005 rule 5. It is copied again with each release the pin in `docs.yml` takes, and `build/Test-Site.ps1` tests
   it offline.
5. The API map's data and `build/Assert-ApiMap.ps1` stay here.

## Options considered

- Keep the site's own landing and API map components. Rejected: the build fails them from v0.23.0.
- Keep `build/site.ps1` as a wrapper. Rejected: it repeats the launcher's logic, which the toolchain tests.
- The master page with the toolchain's launcher (chosen).

## Consequences

- The site's look follows the toolchain's releases.
- The landing page has no "Where to go next" list.
- A contributor runs `node build/site.mjs`.
- Taking a toolchain release means moving the pin and copying the launcher again.

## References

- [#106](https://github.com/NCodeGroup/PropertyBag/issues/106)
- [ADR-1005](1005-the-documentation-site-is-narrative-guides-built-by-a-shared-toolchain-outside-this-repository.md):
  The documentation site is narrative guides, built by a shared toolchain outside this repository
- NCodeGroup/docs `CONTRACT.md` sections 2, 3, 7 and 9 at v0.23.0
- `docs/site/`, `build/site.mjs`, `build/Test-Site.ps1`
