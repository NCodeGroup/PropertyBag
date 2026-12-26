### Changed

- Updated the project from project-template v0.234.0 to v0.238.0, whose `.github/workflows/code-review-pin.yml` loads the
  NCode Review release a pull request pins before it merges
  ([project-template ADR-0944](docs/decisions/project-template/0944-a-pin-update-of-ncode-review-loads-the-release-before-it-merges.md),
  [project-template#1759](https://github.com/NCodeGroup/project-template/issues/1759)), whose plans can hold a pull
  request for a person's check
  ([project-template ADR-0943](docs/decisions/project-template/0943-a-plan-can-hold-its-pull-request-for-a-persons-check.md),
  [project-template#1752](https://github.com/NCodeGroup/project-template/issues/1752)), and whose landing check compares
  a pull request's `Release:` line with `version.json`
  ([project-template ADR-0945](docs/decisions/project-template/0945-the-landing-check-compares-a-pull-requests-release-line-with-its-heads-version.md),
  [project-template#1810](https://github.com/NCodeGroup/project-template/issues/1810)); the update changes no behavior of
  the library.
