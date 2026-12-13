### Added

- Both packages are trim and Native AOT compatible: each declares `IsAotCompatible`, so the build fails on a change that breaks a trimmed or ahead-of-time compiled application, and CI publishes `tests/NCode.PropertyBag.AotSmoke` with Native AOT and runs it ([ADR-1018](docs/decisions/1018-the-packages-are-trim-and-native-aot-compatible-and-ci-proves-it.md)).
