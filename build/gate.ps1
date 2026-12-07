# Copyright © NCode Group
# SPDX-License-Identifier: Apache-2.0

#requires -version 7
<#
.SYNOPSIS
    The project's gate: the sample key check, the README samples check (build/Assert-Markdown.ps1, tested offline by build/Test-AssertMarkdown.ps1), the API map check (build/Assert-ApiMap.ps1, whose rules build/Test-AssertApiMap.ps1 tests offline first), the XML documentation examples check (build/Test-XmlDocExamples.ps1, tested by build/Test-TestXmlDocExamples.ps1) and the site launcher's offline test (build/Test-Site.ps1), the package comparison's offline test (build/Test-ComparePackages.ps1), then the Definition of Done, build/dod.ps1, whose Format stage runs the CSharpier check (project-template ADR-0148, ADR-1003, ADR-1006).
.DESCRIPTION
    build/dod.ps1 is template-owned and has no stage for the samples, so this script runs those checks before it, as
    project-template ADR-0117 says. -Fast and -Filter are passed on to build/dod.ps1.
#>
[CmdletBinding()]
param([switch]$Fast, [string]$Filter)
$ErrorActionPreference = 'Stop'
Push-Location (Split-Path -Parent $PSScriptRoot)
try {
    dotnet tool restore
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # The READMEs and the site's pages take their samples by key from every C# file, so every marker has the one form
    # both tools read alike, a key is PascalCase and defined once, and only a site sample's key, in
    # tests/NCode.PropertyBag.Site.Tests, starts with Site (ADR-1006). The check's rules are tested offline first, so a
    # rule broken in the check fails here instead of passing every key.
    ./build/Test-AssertSampleKeys.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    ./build/Assert-SampleKeys.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # The READMEs' C# samples are copied from the tests (ADR-1003), and MarkdownSnippets must leave the site's pages
    # alone (ADR-1006): build/Assert-Markdown.ps1 fails on a README or page dotnet mdsnippets changes. Its rules are
    # tested offline first, so a rule broken in the check fails here instead of passing every README.
    ./build/Test-AssertMarkdown.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    ./build/Assert-Markdown.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # The API map check's rules are tested offline first, so a rule broken in build/Assert-ApiMap.ps1 fails here
    # instead of passing every map.
    ./build/Test-AssertApiMap.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # The API map on /reference/api-map/ lists every line of both PublicAPI.Shipped.txt files once.
    ./build/Assert-ApiMap.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # Every example in the XML documentation ships to IntelliSense, so each must compile as written. The check's rules
    # are tested against fixtures first, so a rule broken in the check fails here instead of passing every example.
    ./build/Test-TestXmlDocExamples.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    ./build/Test-XmlDocExamples.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # build/site.mjs, the documentation toolchain's launcher (ADR-1016), finds the toolchain from the main checkout and
    # from a worktree alike; it is tested offline, with fake toolchains, though the gate does not build the site.
    ./build/Test-Site.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    # build/Compare-Packages.ps1 compares a release's rebuild with the release's packages, entry by entry, in
    # reproducible-build.yml (ADR-1010, ADR-1012); its rules are tested offline here, so a rule broken in the comparison
    # fails before CI relies on it.
    ./build/Test-ComparePackages.ps1
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    $dod = @{}
    if ($Fast) { $dod.Fast = $true }
    if ($Filter) { $dod.Filter = $Filter }
    & (Join-Path $PSScriptRoot 'dod.ps1') @dod
    exit $LASTEXITCODE
}
finally { Pop-Location }
