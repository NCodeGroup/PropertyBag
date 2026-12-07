# Copyright © NCode Group
# SPDX-License-Identifier: Apache-2.0

#requires -version 7
<#
.SYNOPSIS
    Tests build/site.mjs, the NCodeGroup/docs launcher, against fake toolchains, offline.
.DESCRIPTION
    Covers the launcher run from the main checkout, which finds the toolchain beside it; the launcher run from a
    worktree of that checkout, which finds the same toolchain and passes --out, --port and --browser on; the exit
    code of the toolchain's script, which the launcher returns; DOCS_TOOLCHAIN and --toolchain, which name another
    toolchain; a missing toolchain; a --toolchain or --toolchain= with no folder; a launcher outside any Git
    repository, which cannot find the toolchain beside it; and no command, which runs the toolchain's script with no
    arguments. The fixture is a temporary Git repository with one worktree and toolchain folders whose
    scripts/site.mjs only log their arguments, so it needs Node.js but not the NCodeGroup/docs toolchain. Each case
    checks the exit code and, where the toolchain runs, the arguments it was given. Without Node.js on PATH it prints
    that it skipped and exits 0, as build/dod.ps1's Markdown stage does.
    Exits 1 on the first failed check. build/gate.ps1 runs it.
#>
$ErrorActionPreference = 'Stop'
if (-not (Get-Command node -CommandType Application -ErrorAction SilentlyContinue)) {
    Write-Host 'Site launcher test: skipped, Node.js is not on PATH.'
    exit 0
}
$siteMjs = Join-Path $PSScriptRoot 'site.mjs'
$guid = [guid]::NewGuid().ToString('N')
$root = Join-Path ([IO.Path]::GetTempPath()) "site-test-$guid"
$main = Join-Path $root 'main'
$wt = Join-Path $main '.claude/worktrees/wt'
$log = Join-Path $root 'toolchain.log'
$savedLog = $env:SITE_TEST_LOG
$savedExit = $env:SITE_TEST_EXIT
$savedToolchain = $env:DOCS_TOOLCHAIN

# Runs a native command of the fixture quietly and stops when it fails.
function Invoke-Git {
    $null = git @args 2>&1
    if ($LASTEXITCODE) { throw "git $($args -join ' ') exited $LASTEXITCODE" }
}

# A fake toolchain's scripts/site.mjs logs its name, then its arguments, one per line, and exits with SITE_TEST_EXIT.
function New-Toolchain([string]$Folder, [string]$Name) {
    New-Item -ItemType Directory -Path (Join-Path $Folder 'scripts') -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $Folder 'scripts/site.mjs') -Value @(
        "import { writeFileSync } from 'node:fs';"
        "writeFileSync(process.env.SITE_TEST_LOG, ['$Name', ...process.argv.slice(2)].join('\n') + '\n');"
        'process.exit(Number(process.env.SITE_TEST_EXIT ?? 0));'
    )
}

# Runs the launcher of a checkout with the log deleted first; returns its exit code, its output and the lines logged.
function Invoke-Site([string]$Checkout, [string[]]$Arguments) {
    Remove-Item -LiteralPath $log -ErrorAction SilentlyContinue
    $global:LASTEXITCODE = 0
    $output = & node (Join-Path $Checkout 'build/site.mjs') @Arguments 2>&1 | Out-String
    $code = $LASTEXITCODE
    $lines = @(if (Test-Path -LiteralPath $log) { Get-Content -LiteralPath $log })
    [pscustomobject]@{ Code = $code; Output = $output; Lines = $lines }
}

function Assert-Code($Run, [int]$Expected) {
    if ($Run.Code -ne $Expected) { throw "exited $($Run.Code) instead of ${Expected}:`n$($Run.Output)" }
}

# The logged checkout is checked by reading whoami.txt through its path, never by comparing its spelling.
function Assert-Checkout($Run, [int]$Index, [string]$Name) {
    $line = if ($Index -lt $Run.Lines.Count) { $Run.Lines[$Index] }
    $path = if ($line) { Join-Path $line 'whoami.txt' }
    $isFile = $path -and (Test-Path -LiteralPath $path -PathType Leaf)
    $first = if ($isFile) { Get-Content -LiteralPath $path -TotalCount 1 }
    if ($first -cne $Name) { throw "line $($Index + 1) of the log, '$line', does not lead to whoami.txt with '$Name'" }
}

function Assert-Line($Run, [int]$Index, [string]$Text) {
    if ($Index -ge $Run.Lines.Count -or $Run.Lines[$Index] -cne $Text) {
        throw "line $($Index + 1) of the log is '$($Run.Lines[$Index])' instead of '$Text'"
    }
}

function Invoke-Case {
    param([string]$Name, [scriptblock]$Body)
    try { & $Body }
    catch { Write-Host "FAILED: $Name`n$_"; exit 1 }
    Write-Host "ok: $Name"
}

New-Item -ItemType Directory -Path $root | Out-Null
try {
    # The main checkout, a Git repository that holds the launcher; its toolchain is the folder docs beside it.
    New-Item -ItemType Directory -Path (Join-Path $main 'build') -Force | Out-Null
    Copy-Item -LiteralPath $siteMjs -Destination (Join-Path $main 'build/site.mjs')
    Invoke-Git -C $main init -q -b main
    Invoke-Git -C $main add -A
    Invoke-Git -C $main -c user.name=test -c user.email=test@example.com -c commit.gpgsign=false commit -q -m fixture
    Invoke-Git -C $main worktree add -q $wt -b wt
    # Tells the two checkouts apart, whatever the spelling of their paths.
    Set-Content -LiteralPath (Join-Path $main 'whoami.txt') -Value 'main' -NoNewline
    Set-Content -LiteralPath (Join-Path $wt 'whoami.txt') -Value 'worktree' -NoNewline
    New-Toolchain (Join-Path $root 'docs') 'beside'
    New-Toolchain (Join-Path $root 'elsewhere/docs') 'elsewhere'
    $env:SITE_TEST_LOG = $log
    $env:SITE_TEST_EXIT = '0'
    $env:DOCS_TOOLCHAIN = $null
    $out = Join-Path $root 'out'

    Invoke-Case 'the main checkout finds the toolchain beside it' {
        $run = Invoke-Site $main @('build', '--out', $out)
        Assert-Code $run 0
        Assert-Line $run 0 'beside'
        Assert-Line $run 1 'build'
        Assert-Checkout $run 2 'main'
        Assert-Line $run 3 '--out'
        Assert-Line $run 4 $out
    }

    Invoke-Case 'a worktree finds the same toolchain' {
        $run = Invoke-Site $wt @('check', '--out', $out, '--port', '4500', '--browser', 'chrome')
        Assert-Code $run 0
        Assert-Line $run 0 'beside'
        Assert-Line $run 1 'check'
        Assert-Checkout $run 2 'worktree'
        Assert-Line $run 3 '--out'
        Assert-Line $run 4 $out
        Assert-Line $run 5 '--port'
        Assert-Line $run 6 '4500'
        Assert-Line $run 7 '--browser'
        Assert-Line $run 8 'chrome'
    }

    Invoke-Case "the toolchain's exit code passes through" {
        $env:SITE_TEST_EXIT = '3'
        try { $run = Invoke-Site $main @('preview') }
        finally { $env:SITE_TEST_EXIT = '0' }
        Assert-Code $run 3
    }

    Invoke-Case 'DOCS_TOOLCHAIN and --toolchain name another toolchain' {
        $env:DOCS_TOOLCHAIN = Join-Path $root 'elsewhere/docs'
        try {
            $run = Invoke-Site $main @('build')
            Assert-Code $run 0
            Assert-Line $run 0 'elsewhere'
            $run = Invoke-Site $main @('build', '--toolchain', (Join-Path $root 'docs'))
            Assert-Code $run 0
            Assert-Line $run 0 'beside'
            if ($run.Lines -contains '--toolchain') { throw 'the launcher passed --toolchain on' }
        }
        finally { $env:DOCS_TOOLCHAIN = $null }
    }

    Invoke-Case 'a missing toolchain fails' {
        $run = Invoke-Site $main @('build', "--toolchain=$(Join-Path $root 'nowhere')")
        Assert-Code $run 1
        if ($run.Output -notmatch 'No NCodeGroup/docs toolchain at') { throw "printed:`n$($run.Output)" }
        if (Test-Path -LiteralPath $log) { throw 'the toolchain ran' }
    }

    Invoke-Case '--toolchain without a folder fails' {
        $run = Invoke-Site $main @('build', '--toolchain', '--out', $out)
        Assert-Code $run 2
        if ($run.Output -notmatch '--toolchain needs a folder\.') { throw "printed:`n$($run.Output)" }
        if (Test-Path -LiteralPath $log) { throw 'the toolchain ran' }
    }

    Invoke-Case 'outside a Git repository the launcher cannot find the toolchain' {
        New-Item -ItemType Directory -Path (Join-Path $root 'outside/build') -Force | Out-Null
        Copy-Item -LiteralPath $siteMjs -Destination (Join-Path $root 'outside/build/site.mjs')
        $savedCeiling = $env:GIT_CEILING_DIRECTORIES
        # Git never looks above the fixture, wherever the temporary folder is.
        $env:GIT_CEILING_DIRECTORIES = $root
        try { $run = Invoke-Site (Join-Path $root 'outside') @('build') }
        finally { $env:GIT_CEILING_DIRECTORIES = $savedCeiling }
        Assert-Code $run 1
        if ($run.Output -notmatch 'git cannot name the main checkout') { throw "printed:`n$($run.Output)" }
        if (Test-Path -LiteralPath $log) { throw 'the toolchain ran' }
    }

    Invoke-Case '--toolchain= without a folder fails' {
        $run = Invoke-Site $main @('build', '--toolchain=')
        Assert-Code $run 2
        if ($run.Output -notmatch '--toolchain needs a folder\.') { throw "printed:`n$($run.Output)" }
        if (Test-Path -LiteralPath $log) { throw 'the toolchain ran' }
    }

    Invoke-Case 'no command runs the toolchain with no arguments' {
        $run = Invoke-Site $main @()
        Assert-Code $run 0
        Assert-Line $run 0 'beside'
        if ($run.Lines.Count -ne 1) { throw "the toolchain got arguments:`n$($run.Lines -join "`n")" }
    }
}
finally {
    $env:SITE_TEST_LOG = $savedLog
    $env:SITE_TEST_EXIT = $savedExit
    $env:DOCS_TOOLCHAIN = $savedToolchain
    $removal = git -C $main worktree remove --force $wt 2>&1
    if ($LASTEXITCODE) { Write-Warning "git worktree remove $wt failed: $($removal -join ' ')" }
    Remove-Item -LiteralPath $root -Recurse -Force
}
# Every case passed.
exit 0
