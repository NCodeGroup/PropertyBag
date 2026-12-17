### Changed

- Updated the project from project-template v0.208.0 to v0.212.0, whose Definition of Done, `./build/dod.ps1`, which
  the gate runs, checks a library's README layout in a `README` stage, as CI does
  ([project-template#1238](https://github.com/NCodeGroup/project-template/issues/1238)), and takes `-SkipCoverage`
  ([project-template#1230](https://github.com/NCodeGroup/project-template/issues/1230)), whose
  `.template/Test-NestedCalls.ps1` names each call nested in another call's arguments in C# files
  ([project-template#1353](https://github.com/NCodeGroup/project-template/issues/1353)), whose
  `.template/Get-PlanState.ps1 -ProtectedPathsList` prints the protected paths a branch changes
  ([project-template#1182](https://github.com/NCodeGroup/project-template/issues/1182)), and whose Best Practices
  command suggests `FsCheck.Xunit.v3` for property tests on xUnit v3
  ([project-template ADR-0911](docs/decisions/project-template/0911-property-tests-use-the-fscheck-package-for-the-projects-xunit-version.md));
  `CONTRIBUTING.md` names the README stage, the decision records keep each number of a record amended more than once,
  and the update changes no behavior of the library.
