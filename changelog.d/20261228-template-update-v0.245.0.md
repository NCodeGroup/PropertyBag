### Changed

- Updated the project from project-template v0.238.0 to v0.245.0, whose Claude Code commands longer than one read are
  split into `.claude/command-parts/`
  ([project-template ADR-0953](docs/decisions/project-template/0953-a-claude-code-command-longer-than-one-read-is-split-as-a-skill-is.md),
  [project-template#1770](https://github.com/NCodeGroup/project-template/issues/1770)), whose runs wait on pull requests
  with `.template/watch-pull-requests.mjs` instead of model turns
  ([project-template ADR-0947](docs/decisions/project-template/0947-coordinators-stay-thin-stages-run-in-fresh-contexts-and-code-does-the-mechanics-and-the-waiting.md),
  [project-template#1836](https://github.com/NCodeGroup/project-template/issues/1836)), and whose reviews count no head
  as reviewed when the reviewer failed
  ([project-template ADR-0957](docs/decisions/project-template/0957-a-review-whose-reviewer-failed-is-no-review.md),
  [project-template#1901](https://github.com/NCodeGroup/project-template/issues/1901)); the update changes no behavior
  of the library.
