### Changed

- Updated the project from project-template v0.165.0 to v0.166.0, whose `./.template/Publish-Release.ps1 -Notes <version> -OutFile <file>` writes a release's notes from `CHANGELOG.md` and the entry files in `changelog.d/` without tagging or publishing anything, as `changelog.d/README.md` says ([project-template ADR-0087](docs/decisions/project-template/0087-notes-come-from-publish-release-and-release-none-folds-every-entry-file.md)); it changes no behavior of the library.
