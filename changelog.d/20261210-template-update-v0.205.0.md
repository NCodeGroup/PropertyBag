### Changed

- Updated the project from project-template v0.203.0 to v0.205.0, whose commands run each stage on a general-purpose
  subagent on the model the stage's agent file names when a session's subagent tool can't start the repository's
  custom agents ([project-template#1110](https://github.com/NCodeGroup/project-template/issues/1110)), whose
  `/ship-plan` waits for a release workflow run still going on the merge commit before it tags or publishes
  ([project-template#1077](https://github.com/NCodeGroup/project-template/issues/1077)), whose
  `.template/check-markdown.mjs` skips a fenced block indented under a list item
  ([project-template#1105](https://github.com/NCodeGroup/project-template/issues/1105)), and whose
  `.template/Test-MergeGate.ps1` reads a `required_checks` answer that writes a comma in a check's name twice, which
  this project doesn't set
  ([project-template#1136](https://github.com/NCodeGroup/project-template/issues/1136)); the update changes no
  behavior of the library.
