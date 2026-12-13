# 1018. The packages are trim and Native AOT compatible, and CI proves it

- **Status:** Accepted
- **Date:** 2026-12-13
- **Deciders:** NCode Group

## Context

An application that publishes with trimming or Native AOT gets a warning for each library API the trimmer or the
ahead-of-time compiler cannot analyze, and a library that does not say it is compatible leaves the application to
find out at publish time or at run time. NCode.PropertyBag.Abstractions and NCode.PropertyBag use no reflection,
`Activator`, expression trees or runtime code generation: a bag stores each value as an `object` in a dictionary
keyed by `PropertyBagKey`, which holds a `Type` and a name, and `AddPropertyBag()` registers a concrete
implementation type. Both build with no trim or Native AOT analyzer warning once the analyzers run. Native AOT
links with a native toolchain, the Visual Studio C++ build tools on Windows or clang and zlib's development files on
Linux, which the .NET SDK does not install.

## Decision

**Both packages declare `IsAotCompatible`, and CI publishes a smoke application with Native AOT and runs it.**

1. Each package's project file sets `<IsAotCompatible>true</IsAotCompatible>`, which also sets `IsTrimmable` and turns
   on the trim, single-file and Native AOT analyzers. The build treats each finding as an error, so a finding is
   fixed in the code and never suppressed. An API that cannot be made compatible carries
   `RequiresUnreferencedCode` or `RequiresDynamicCode` with its reason, and this record is amended to name it.
2. `tests/NCode.PropertyBag.AotSmoke` is a console application with `PublishAot`. It registers the factory through
   dependency injection, stores value-type and reference-type values, scopes and restores a value, layers a child
   bag, writes a concurrent bag from several threads and clones a bag, and exits 0 only when every result is as
   expected. It is not packable and is not a test project: it has no test runner and its name does not end in
   `.Tests`.
3. `build/Test-Aot.ps1` publishes it into a temporary folder, runs the native executable and fails unless the
   publish and the run both exit 0. The `native-aot` job of `.github/workflows/ci.yml` runs it on every pull request
   and push to `main`.
4. The gate, `./build/gate.ps1`, does not run it, because a contributor's machine may have no native toolchain.
   `./build/Test-Aot.ps1` runs it on a machine that has one.

## Options considered

- Set only `IsTrimmable`. Rejected: it leaves the Native AOT analyzer off, so a change that breaks ahead-of-time
  compilation passes the build.
- Rely on the analyzers alone. Rejected: they cannot see a failure that only shows in the compiled application, such
  as a generic instantiation the compiler did not generate.
- Publish the smoke application in the gate. Rejected: every contributor would need a native toolchain to pass it.
- Declare `IsAotCompatible` and prove it in CI with a published smoke application (chosen).

## Consequences

- An application that publishes with trimming or Native AOT can use both packages, and the READMEs and the
  documentation site say so.
- A change that adds reflection, `Activator`, expression trees or runtime code generation fails the build or the
  smoke application.
- Every restore of the solution downloads the Native AOT compiler packages from nuget.org.
- A public API added later is covered by the smoke application only when someone extends it.

## References

- `src/NCode.PropertyBag.Abstractions/NCode.PropertyBag.Abstractions.csproj`
- `src/NCode.PropertyBag/NCode.PropertyBag.csproj`
- `tests/NCode.PropertyBag.AotSmoke/Program.cs`
- `build/Test-Aot.ps1`
- [Native AOT deployment](https://learn.microsoft.com/dotnet/core/deploying/native-aot/)
- [ADR-1002](1002-the-packages-target-only-supported-lts-dotnet-versions.md): the packages target only supported
  LTS .NET versions.
