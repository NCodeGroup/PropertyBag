# Architecture Decision Records

How NCode.PropertyBag records its decisions: one short Markdown file per decision, kept in this folder and changed in
the same pull request as the code it explains.

## When to Write One

Write a record for a non-obvious choice that someone would otherwise question again: a design with real alternatives,
a trade-off that looks wrong without its reasons, or a departure from the project template. The conventions themselves
go in `AGENTS.md` or the instruction files it lists; a record explains why a convention is what it is.
`/analyze-decision` compares the options and writes one, in a worktree of its own, where it lands with the plan that
builds it. Work bigger than one plan starts as a design document in `docs/designs/`, from
[its template](../designs/_template.md), and each of its decisions becomes a record here when its phase lands.

## How to Write One

- Copy [0000-template.md](0000-template.md) to `NNNN-kebab-case-title.md`, starting from `1000`. Numbers below 1000
  are the project template's, in [project-template/](project-template/README.md), so an ADR number names one record
  across both folders. `.template/Test-AdrIndex.ps1` fails a new record numbered below 1000; records the project
  already had keep their numbers.
- Take a number no one else holds. Fetch first, then take the next number above both the highest record numbered 1000
  or more on `origin/<default branch>` and any record an open branch, pull request or worktree is writing. Check again
  after rebasing or merging the default branch, and when the number was taken meanwhile, renumber the file, its title,
  its index row and every link to it. Two records never share a number; `.template/Test-AdrIndex.ps1` fails when they
  do.
- Add the record to the index below, in the same change.

## Statuses

- `Proposed`: the decision is open.
- `Accepted`: the decision holds.
- `Deprecated`: the decision no longer applies, and nothing replaces it.
- `Superseded by NNNN`: a later record replaces it whole.

Never rewrite the decision of an accepted record; fixing a typo or a broken link is fine. A changed decision is a new
record, and the old record's status and index row say so. When the new record changes only part of the old one, the old
one stays `Accepted` with a note, "Accepted (amended by NNNN)", and the new one's index row says "(amends NNNN)". A
record amended again keeps each number in its note, in ascending order, such as "Accepted (amended by 0012 and 0015)",
and an index row whose record both amends one and is amended holds both notes, the amends first. The old record's text
is not edited beyond its status line. A record that one record replaces while another changes the rules it held, in the
same change, names both on its status line and index row, "Superseded by NNNN and MMMM", and drops its "(amended by
NNNN)" note: an earlier amendment stays recorded in the amending record's `Amends:` line and its index row.

## What a Record Is

A record is a decision the project made, not an authority. Where an external standard or current security practice
governs, it wins: a record that conflicts with one is superseded to align with it, never cited to justify the
deviation.

## Writing Rules

- Write every section in the present tense, so it reads the same a year later: what is, and why. Avoid words that
  date it, such as "now", "new", "currently", "previously", "originally", "we decided to change" or "the first
  version"; the history belongs in the commit log and in the records a record supersedes.
- Give a volatile fact (a price, a quota, a limit, a supported version) its source and the date it was read, and mark
  an estimate as an estimate.
- Name a pinned tool, package, action or template version by the file that pins it, such as a workflow or
  `.copier-answers.yml`, never by its version number, so a routine pin bump leaves the record true.
- Keep a record short, and link to the code, issues and records it depends on rather than restating them.

## The Template's Decisions

The project template's own decisions are in [project-template/](project-template/README.md). Template updates replace
that folder. To decide otherwise, write a record here that says "Supersedes: project-template ADR-NNNN" and list the
override in `AGENTS.md`.

## Index

| ADR | Decision | Status |
| --- | --- | --- |
| [1000](1000-disposing-a-scope-restores-the-previous-value.md) | Disposing a scope restores the previous value | Accepted |
| [1001](1001-public-names-that-trip-naming-analyzers-keep-their-suppressions-until-the-next-major-version.md) | Public names that trip naming analyzers keep their suppressions until the next major version | Superseded by 1004 |
| [1002](1002-the-packages-target-only-supported-lts-dotnet-versions.md) | The packages target only supported LTS .NET versions | Accepted (amended by 1015) |
| [1003](1003-readme-samples-are-compiled-tests-that-markdownsnippets-copies-into-the-readmes.md) | README samples are compiled tests that MarkdownSnippets copies into the READMEs | Accepted |
| [1004](1004-public-names-pass-the-naming-analyzers-without-suppressions.md) | Public names pass the naming analyzers without suppressions (supersedes 1001) | Accepted |
| [1005](1005-the-documentation-site-is-narrative-guides-built-by-a-shared-toolchain-outside-this-repository.md) | The documentation site is narrative guides, built by a shared toolchain outside this repository | Accepted (amended by 1016 and 1019) |
| [1006](1006-site-samples-are-compiled-tests-in-a-project-of-their-own-included-by-key-when-the-site-is-built.md) | Site samples are compiled tests in a project of their own, included by key when the site is built | Accepted |
| [1007](1007-ncodegroup-docs-releases-are-taken-without-a-cooldown-during-the-build-out.md) | NCodeGroup/docs releases are taken without a cooldown during the build-out | Accepted (amended by 1013 and 1017) |
| [1008](1008-the-documentation-site-is-published-to-github-pages-from-the-default-branch.md) | The documentation site is published to GitHub Pages from the default branch | Accepted |
| [1009](1009-the-documentation-site-is-served-at-propertybag-ncode-io.md) | The documentation site is served at propertybag.ncode.io | Accepted |
| [1010](1010-package-builds-are-reproducible-and-ci-compares-rebuilds-entry-by-entry.md) | Package builds are reproducible, and CI compares rebuilds entry by entry | Accepted (amended by 1012) |
| [1011](1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md) | New capabilities are extension members and new types, and the interfaces stay unchanged within a major version | Accepted |
| [1012](1012-the-template-ci-job-builds-each-commit-twice-and-the-project-workflow-rebuilds-releases.md) | The template's CI job builds each commit twice, and the project's workflow rebuilds releases (amends 1010) | Accepted |
| [1013](1013-ncode-review-v1-5-0-is-adopted-inside-the-cooldown-for-the-approver.md) | NCode Review v1.5.0 is adopted inside the cooldown for the approver (amends 1007) | Accepted |
| [1014](1014-the-project-keeps-one-owner-and-aims-for-the-openssf-best-practices-passing-level.md) | The project keeps one owner and aims for the OpenSSF Best Practices passing level | Accepted |
| [1015](1015-the-packages-depend-on-their-target-frameworks-release-band.md) | The packages depend on their target framework's release band (amends 1002) | Accepted |
| [1016](1016-the-documentation-site-is-laid-out-on-the-toolchains-library-master-page.md) | The documentation site is laid out on the toolchain's library master page (amends 1005) | Accepted (amended by 1019) |
| [1017](1017-the-documentation-toolchains-pin-is-the-commit-docs-yml-names.md) | The documentation toolchain's pin is the commit docs.yml names (amends 1007) | Accepted |
| [1018](1018-the-packages-are-trim-and-native-aot-compatible-and-ci-proves-it.md) | The packages are trim and Native AOT compatible, and CI proves it | Accepted |
| [1019](1019-the-documentation-site-shows-the-generated-api-reference-and-has-no-api-map.md) | The documentation site shows the generated API reference and has no API map (amends 1005 and 1016) | Accepted |
