### Changed

- Updated the project from project-template v0.213.1 to v0.227.0, whose `.template/check-markdown.mjs` fails a list
  item that only links a decision record, so each such item in the project's decision records names its record's
  title ([project-template#1287](https://github.com/NCodeGroup/project-template/issues/1287)), whose
  `.template/check-default-branch.mjs` checks the default branch's newest commit for the run commands
  ([project-template#1541](https://github.com/NCodeGroup/project-template/issues/1541),
  [project-template ADR-0918](docs/decisions/project-template/0918-the-default-branch-check-prints-its-state-and-one-line-per-finding.md)),
  whose state script prints `in-pre-release: yes` or `no`
  ([project-template#1559](https://github.com/NCodeGroup/project-template/issues/1559),
  [project-template ADR-0923](docs/decisions/project-template/0923-the-state-script-names-its-computed-pre-release-line-in-pre-release.md)),
  whose planning, shipping and feedback commands follow its changes, and whose decision records ADR-0920 to
  ADR-0924 describe plans for another repository, the baseline's merge queue, `/plan-fable`'s sizing and the dev
  container's base image; the update changes no behavior of the library.
