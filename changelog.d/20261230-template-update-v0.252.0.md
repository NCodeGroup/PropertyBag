### Changed

- Updated the project from project-template v0.245.0 to v0.252.0, with which GitHub Copilot CLI and Claude Code each load
  every instruction file once
  ([project-template ADR-0970](docs/decisions/project-template/0970-each-agent-tool-loads-each-instruction-file-once.md)),
  Copilot CLI keeps its long context window
  ([project-template ADR-0972](docs/decisions/project-template/0972-a-repository-that-names-copilot-clis-model-names-its-context-tier-too.md)),
  and the release workflow queues every merge's run
  ([project-template ADR-0962](docs/decisions/project-template/0962-the-tag-workflow-queues-every-push-run.md),
  [project-template#1964](https://github.com/NCodeGroup/project-template/issues/1964)); the update changes no behavior
  of the library.
