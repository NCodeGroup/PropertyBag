### Changed

- Updated the project from project-template v0.205.0 to v0.208.0, whose Copilot skills read the plan format, the
  problems-and-lessons section and the steps of the longer commands from parts in their own `references/` folders
  ([project-template ADR-0906](docs/decisions/project-template/0906-a-shipped-skill-longer-than-one-read-is-split-into-parts-in-its-own-folder.md),
  [project-template ADR-0907](docs/decisions/project-template/0907-a-split-skills-files-keep-within-a-read-limit-and-a-split-proves-its-text-unchanged.md)),
  whose `.template/Get-PlanState.ps1` prints `protected-paths`, which `/ship-plan` builds the pull request's
  `Protected paths changed:` list from
  ([project-template#1158](https://github.com/NCodeGroup/project-template/issues/1158)), whose `/ship-plan` takes
  the extra instruction `answered`
  ([project-template#1159](https://github.com/NCodeGroup/project-template/issues/1159)), whose Claude Code commands
  `/plan-fable` and `/replan-fable` plan on Fable when a person starts them
  ([project-template ADR-0908](docs/decisions/project-template/0908-a-person-starts-plan-fable-and-replan-fable-to-plan-on-fable.md)),
  and whose Best Practices map answers `dynamic_analysis_unsafe` by checking for `unsafe` code, which this project
  has none of
  ([project-template#1144](https://github.com/NCodeGroup/project-template/issues/1144)); the update changes no
  behavior of the library.
