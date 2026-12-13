# Copyright © NCode Group
# SPDX-License-Identifier: Apache-2.0

#requires -version 7
<#
.SYNOPSIS
    Publishes tests/NCode.PropertyBag.AotSmoke with Native AOT, runs it and fails unless it exits with 0 (ADR-1018).
.DESCRIPTION
    The publish fails on any trim or Native AOT warning, because the build treats warnings as errors. The smoke
    application then runs as the native executable the publish wrote, so a failure that only shows in AOT-compiled
    code fails here. Native AOT needs a native toolchain: the Visual Studio C++ build tools on Windows, clang and
    zlib's development files on Linux. CI runs this script in the native-aot job of .github/workflows/ci.yml.
.PARAMETER Configuration
    The build configuration to publish. Defaults to Release, which CI runs.
.EXAMPLE
    ./build/Test-Aot.ps1
#>
[CmdletBinding()]
param([ValidateSet('Debug', 'Release')][string]$Configuration = 'Release')
$ErrorActionPreference = 'Stop'

$name = 'NCode.PropertyBag.AotSmoke'
$root = Split-Path -Parent $PSScriptRoot
$project = Join-Path $root "tests/$name/$name.csproj"
$output = Join-Path ([IO.Path]::GetTempPath()) "ncode-propertybag-aot-$([guid]::NewGuid().ToString('N'))"

try {
    dotnet publish $project --configuration $Configuration --output $output
    if ($LASTEXITCODE) { throw "dotnet publish failed with exit code $LASTEXITCODE." }

    $executable = Join-Path $output ($IsWindows ? "$name.exe" : $name)
    if (-not (Test-Path -LiteralPath $executable -PathType Leaf)) { throw "The publish wrote no native executable at $executable." }

    & $executable
    if ($LASTEXITCODE) { throw "The Native AOT smoke application exited with code $LASTEXITCODE." }

    Write-Host 'Native AOT smoke test: PASSED'
}
finally {
    Remove-Item -LiteralPath $output -Recurse -Force -ErrorAction SilentlyContinue
    if (Test-Path -LiteralPath $output) { Write-Warning "The publish output at $output could not be deleted." }
}
