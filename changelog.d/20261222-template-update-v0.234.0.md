### Changed

- Updated the project from project-template v0.227.0 to v0.234.0, whose pull request descriptions list the issues a
  plan leaves open ([project-template#1638](https://github.com/NCodeGroup/project-template/issues/1638)), whose
  `/run-feedback` reads every page of a pull request's threads and comments
  ([project-template#1649](https://github.com/NCodeGroup/project-template/issues/1649)), whose
  `/review-plan-diff` keeps a plan within 65,000 characters
  ([project-template#1694](https://github.com/NCodeGroup/project-template/issues/1694)), whose
  `.template/Publish-Release.ps1` reads the repository's address again after a read that fails for a moment
  ([project-template#1696](https://github.com/NCodeGroup/project-template/issues/1696)), and whose decision records
  [project-template ADR-0925](docs/decisions/project-template/0925-an-outside-plans-target-is-the-repository-that-holds-the-storys-files.md)
  and
  [project-template ADR-0926](docs/decisions/project-template/0926-the-baseline-turns-off-approval-settings-that-block-every-merge-in-a-ruleset-of-the-owners.md)
  describe an outside plan's target and the baseline's approval settings; `docs/api-compatibility.md` says how a
  local pack proves the package validation baseline and how a restore recovers from NU1102
  ([project-template#1628](https://github.com/NCodeGroup/project-template/issues/1628)); the update changes no
  behavior of the library.
