### Changed

- Updated the project from project-template v0.191.0 to v0.203.0, whose `.template/Test-MergeGate.ps1` counts a
  merge queue that merges one pull request at a time in place of the up-to-date requirement, ready for the merge
  queue `tools/Set-RepositoryBaseline.ps1` adds to every public repository's `Protect main` ruleset once each
  required check runs on `merge_group`, and whose `.template/find-merge-hotspots.mjs` lists the files merges into
  the default branch change most and conflict in
  ([project-template ADR-0904](docs/decisions/project-template/0904-a-public-repository-merges-through-a-merge-queue-and-a-high-churn-file-takes-the-paved-path.md));
  the template's new `required_checks` and `mutable_releases` answers let a repository's answers record every
  setting the baseline takes for it, and this project sets neither
  ([project-template ADR-0903](docs/decisions/project-template/0903-a-repositorys-answers-record-every-setting-the-baseline-takes-for-it.md)),
  `.github/workflows/code-review.yml` pins NCode Review v1.8.0, and the update changes no behavior of the library.
