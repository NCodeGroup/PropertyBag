### Changed

- Updated the project from project-template v0.212.0 to v0.213.1, whose issues open with a `Waits on` callout when
  their work waits on an event no issue tracks
  ([project-template ADR-0914](docs/decisions/project-template/0914-an-issue-that-waits-on-an-event-no-issue-tracks-opens-with-a-waits-on-callout.md)),
  whose rendered CI runs no separate README layout check, since `./build/dod.ps1` runs it
  ([project-template#1506](https://github.com/NCodeGroup/project-template/issues/1506)), whose
  `./build/Update-PublicApi.ps1` records an experimental API's entries
  ([project-template#1453](https://github.com/NCodeGroup/project-template/issues/1453),
  [project-template#1457](https://github.com/NCodeGroup/project-template/issues/1457)), whose planning, shipping and
  review commands follow its changes, and whose decision records
  [ADR-0917](docs/decisions/project-template/0917-the-default-branch-check-reads-workflow-triggers-without-a-package.md),
  [ADR-0918](docs/decisions/project-template/0918-the-default-branch-check-prints-its-state-and-one-line-per-finding.md)
  and
  [ADR-0919](docs/decisions/project-template/0919-a-default-branch-check-that-cant-run-stops-the-line.md)
  describe the default-branch check
  ([project-template#1540](https://github.com/NCodeGroup/project-template/issues/1540)); the update changes no
  behavior of the library.
- Each package's release notes link `CHANGELOG.md` and the `changelog.d` entries no release section holds yet, each
  only where it exists, instead of `CHANGELOG.md` alone
  ([project-template#1454](https://github.com/NCodeGroup/project-template/issues/1454)).
