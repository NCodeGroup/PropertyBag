# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.2.1] - 2026-12-18

### Changed

- Package validation compares each package with the published 2.2.0 package.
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
- Updated the project from project-template v0.212.0 to v0.213.1, whose issues open with a `Waits on` callout when
  their work waits on an event no issue tracks
  ([project-template ADR-0914](docs/decisions/project-template/0914-an-issue-that-waits-on-an-event-no-issue-tracks-opens-with-a-waits-on-callout.md)),
  whose rendered CI runs no separate README layout check, since `./build/dod.ps1` runs it
  ([project-template#1506](https://github.com/NCodeGroup/project-template/issues/1506)), whose
  `./build/Update-PublicApi.ps1` records an experimental API's entries
  ([project-template#1453](https://github.com/NCodeGroup/project-template/issues/1453),
  [project-template#1457](https://github.com/NCodeGroup/project-template/issues/1457)), whose planning, shipping and
  review commands follow its changes, and whose decision records
  [ADR-0917](docs/decisions/project-template/0917-the-default-branch-check-reads-workflow-triggers-without-a-package.md),
  [ADR-0918](docs/decisions/project-template/0918-the-default-branch-check-prints-its-state-and-one-line-per-finding.md)
  and
  [ADR-0919](docs/decisions/project-template/0919-a-default-branch-check-that-cant-run-stops-the-line.md)
  describe the default-branch check
  ([project-template#1540](https://github.com/NCodeGroup/project-template/issues/1540)); the update changes no
  behavior of the library.
- Each package's release notes link `CHANGELOG.md` and the `changelog.d` entries no release section holds yet, each
  only where it exists, instead of `CHANGELOG.md` alone
  ([project-template#1454](https://github.com/NCodeGroup/project-template/issues/1454)).

## [2.2.0] - 2026-12-13

### Added

- Both packages are trim and Native AOT compatible: each declares `IsAotCompatible`, so the build fails on a change that breaks a trimmed or ahead-of-time compiled application, and CI publishes `tests/NCode.PropertyBag.AotSmoke` with Native AOT and runs it ([ADR-1018](docs/decisions/1018-the-packages-are-trim-and-native-aot-compatible-and-ci-proves-it.md)).

### Changed

- Package validation compares each package with the published 2.1.3 package.
- NCode Review v1.7.0 reviews this repository's pull requests: it reviews a pull request from a fork once it is ready and never approves it, and reviews Dependabot's when it opens and after each push Dependabot makes and approves a clean one, so the NCode Review pin bump merges with no maintainer's approval; `.github/workflows/code-review.yml` takes project-template v0.153.0's, and `CONTRIBUTING.md`, `GOVERNANCE.md` and `AGENTS.md` say so ([#82](https://github.com/NCodeGroup/PropertyBag/issues/82), [project-template ADR-0041](docs/decisions/project-template/0041-ncode-review-reviews-and-approves-dependabots-pull-requests.md), [project-template ADR-0043](docs/decisions/project-template/0043-ncode-review-reviews-a-forks-ready-pull-request-and-never-approves-it.md)).
- `.github/workflows/code-review.yml` drops the commented exception that pinned NCode Review v1.7.0 inside project-template ADR-0009's three-day cooldown, which ended for v1.7.0 on 2026-11-30; the pin stays at v1.7.0 ([#88](https://github.com/NCodeGroup/PropertyBag/issues/88), [project-template ADR-0009](docs/decisions/project-template/0009-new-dependency-versions-wait-a-cooldown.md)).
- Updated the project from project-template v0.153.0 to v0.154.1, whose update ends with the one command that brings the repository's GitHub settings up to the template version, `tools/Set-RepositoryBaseline.ps1 -Repo NCodeGroup/PropertyBag`, which reads the required checks from the default branch's `.copier-answers.yml`, `AGENTS.md` and workflows ([project-template ADR-0068](docs/decisions/project-template/0068-a-repositorys-answers-are-its-manifest-and-the-baseline-needs-only-its-name.md)); it also brings CI's Markdown check, which leaves out `vendor/` folders, the template's commands and decision records, and the template's comments wrapped at 120 columns, and changes no behavior of the library.
- Updated the project from project-template v0.154.1 to v0.154.5, a run of fix releases: CodeQL's workflow counts a JavaScript or TypeScript file only outside folders whose names start with a dot, which CodeQL's extractor skips, the template's update scripts keep Copier's clone of the template in a folder of each run's own, and the template's commands recommend the merge of a pull request whose first review has no finding; it changes no behavior of the library.
- Updated the project from project-template v0.154.5 to v0.156.0, which adds the `/run-epic` command, which takes an epic from open to closed one pass at a time, has `/run-issues`, `/run-issues-all-in` and `/run-feedback` open their merge recommendation with `Autopilot: ready to merge at <head commit>.`, and has a template update's planning and follow-up check judge every open follow-up issue, so the update's pull request closes those it completes; it changes no behavior of the library.
- Updated the project from project-template v0.156.0 to v0.158.0, whose Stop the Line in `/run-issues`, `/run-issues-all-in`, `/run-feedback` and `/run-epic` leaves Dependabot's update jobs out of the runs on the default branch ([project-template ADR-0069](docs/decisions/project-template/0069-a-dependabot-update-job-doesnt-stop-the-line.md)), whose `/plan-template-update` takes a project-owned hunk that an open follow-up deferred, whose `/run-epic` runs an epic in another repository and holds a story until its blocker's release is published ([project-template ADR-0070](docs/decisions/project-template/0070-a-story-blocked-by-a-release-starts-once-the-release-is-published.md), [project-template ADR-0072](docs/decisions/project-template/0072-a-story-blocked-by-an-image-release-starts-once-the-registry-lists-its-digest.md)), and whose release workflow starts `publish-image.yml` where a project builds a container image, which this one doesn't ([project-template ADR-0071](docs/decisions/project-template/0071-a-release-publishes-its-container-image-to-the-github-container-registry.md)); `AGENTS.md`'s Landing section says so, and the update changes no behavior of the library.
- Updated the project from project-template v0.158.0 to v0.162.0, whose release workflow also runs every hour and tags and publishes a release whose push event GitHub dropped ([project-template ADR-0016](docs/decisions/project-template/0016-releases-are-tagged-and-published-when-their-pull-request-merges.md)), whose `publish.yml` also publishes packages from a version tag on a protected release line, as `GOVERNANCE.md` and `docs/assurance-case.md` say ([project-template ADR-0074](docs/decisions/project-template/0074-images-publish-from-protected-release-lines-and-only-where-releases-publish-and-their-check-caches-layers.md)), whose releases carry no prerelease label ([project-template ADR-0075](docs/decisions/project-template/0075-a-releases-version-carries-no-prerelease-label.md)), and whose Stop the Line in `/run-issues`, `/run-issues-all-in`, `/run-feedback` and `/run-epic` treats a push workflow that never ran on a merge commit within two hours as a failed run, as `AGENTS.md`'s Landing section says ([project-template ADR-0080](docs/decisions/project-template/0080-a-push-workflow-that-doesnt-run-on-a-merge-commit-stops-the-line.md)); it changes no behavior of the library.
- Updated the project from project-template v0.162.0 to v0.165.0, which keeps each change's changelog entries in a file of its own in `changelog.d/`, as `CONTRIBUTING.md` says, so changes made at the same time don't conflict on `CHANGELOG.md` ([project-template ADR-0081](docs/decisions/project-template/0081-changelog-entries-are-a-file-per-plan-and-the-merge-settles-the-version.md)), whose CodeQL workflow skips its jobs in a merge queue, where the push run analyzes the same merge commit ([project-template ADR-0084](docs/decisions/project-template/0084-a-merge-queues-codeql-run-analyzes-nothing.md)), and whose release workflow fails, naming the exit code, when it can't look up the commit to tag; it changes no behavior of the library.
- Updated the project from project-template v0.165.0 to v0.166.0, whose `./.template/Publish-Release.ps1 -Notes <version> -OutFile <file>` writes a release's notes from `CHANGELOG.md` and the entry files in `changelog.d/` without tagging or publishing anything, as `changelog.d/README.md` says ([project-template ADR-0087](docs/decisions/project-template/0087-notes-come-from-publish-release-and-release-none-folds-every-entry-file.md)); it changes no behavior of the library.
- Updated the project from project-template v0.166.0 to v0.167.1, whose `/run-epic` asks once whether to run one pass or run on autopilot ([project-template ADR-0088](docs/decisions/project-template/0088-the-epic-runner-asks-once-whether-to-run-one-pass-or-run-on-autopilot.md)), and whose `/ship-plan`, `/run-issues` and `/run-feedback` land a pull request that a renumber or merge step merged the default branch into with a merge commit, else a squash, never by rebasing ([project-template ADR-0089](docs/decisions/project-template/0089-a-pull-request-holding-a-merge-of-the-default-branch-never-lands-by-rebasing.md)); it changes no behavior of the library.
- Updated the project from project-template v0.167.1 to v0.173.0, whose Claude Code settings turn auto memory off, so a lesson no change holds goes into an issue ([project-template ADR-0090](docs/decisions/project-template/0090-claude-codes-auto-memory-is-off-and-a-lesson-no-change-holds-is-an-issue.md)), whose `.template/Test-MergeGate.ps1 -Landing -PullRequest <number>` counts NCode Review's approver as set up from its approval of the pull request's head where its secret can't be read ([project-template ADR-0091](docs/decisions/project-template/0091-the-landing-check-counts-the-approvers-approval-of-the-head-where-its-secret-cant-be-read.md)), and whose planning commands stop on a story a `/run-epic` run holds; `build/Install-Dotnet.ps1`, `build/Test-DotnetSupport.ps1`, `build/Update-Baseline.ps1` and `.template/Test-ReproducibleBuild.ps1` now need PowerShell 7.6 or later, which `CONTRIBUTING.md` and `AGENTS.md` name; it changes no behavior of the library.
- Updated the project from project-template v0.173.0 to v0.175.0, whose agent commands and prompts end by filing what each run taught as issues, the problems met with the template's shipped files in NCodeGroup/project-template, which `AGENTS.md`'s new `template-feedback` Landing line names, and the lessons about this project as follow-ups ([project-template ADR-0092](docs/decisions/project-template/0092-every-command-files-the-problems-and-lessons-of-its-run-as-issues.md)), whose `/ship-plan` files a follow-up in the repository whose files it changes ([project-template ADR-0093](docs/decisions/project-template/0093-a-follow-up-is-filed-in-the-repository-whose-files-it-changes.md)), and whose update names a package's `Description` or `PackageTags` only when the build lost it ([project-template ADR-0158](docs/decisions/project-template/0158-package-metadata-drift-names-only-lost-metadata.md)); it changes no behavior of the library.
- The documentation site is built with NCodeGroup/docs v0.19.0, whose toolchain installs and runs with pnpm, and the local site commands follow it: `CONTRIBUTING.md` says the toolchain's setup installs its packages with `pnpm install --frozen-lockfile`, and it and `build/site.ps1`'s help name `pnpm run browser`, which installs the browser the layout check uses ([#103](https://github.com/NCodeGroup/PropertyBag/issues/103), [ADR-1007](docs/decisions/1007-ncodegroup-docs-releases-are-taken-without-a-cooldown-during-the-build-out.md)).
- Updated the project from project-template v0.175.0 to v0.181.0, whose Definition of Done, `./build/dod.ps1`, which the gate runs, checks the Markdown links in a `Markdown` stage, as CI's `Markdown checks` job does, when Node.js is on `PATH`, whose `/run-issues-all-in` filter run takes the maintainer's word in the session as authorizing protected paths ([project-template ADR-0094](docs/decisions/project-template/0094-a-maintainers-word-in-the-session-authorizes-protected-paths-in-a-filter-run.md)), and which sets the stack of a web frontend and of a documentation site, whose toolchain this project's site already uses ([project-template ADR-0095](docs/decisions/project-template/0095-a-web-frontend-uses-typescript-react-and-mui-and-a-documentation-site-uses-starlight.md)); `CONTRIBUTING.md` names PowerShell 7.6 or later and the Markdown stage, and the update changes no behavior of the library.
- The documentation site is laid out on the library master page of NCodeGroup/docs v0.23.0: the toolchain draws the landing page's hero with the install command, the package's badges, the "Find your situation" list and the API map's cards, and the site keeps its pages, samples, settings and API map data; `node build/site.mjs build`, `check` and `dev`, the toolchain's own launcher, build, check and serve the site from the main checkout or a worktree ([#106](https://github.com/NCodeGroup/PropertyBag/issues/106), [ADR-1016](docs/decisions/1016-the-documentation-site-is-laid-out-on-the-toolchains-library-master-page.md)).
- Updated the project from project-template v0.181.0 to v0.191.0, whose workflow runs planning and re-planning on Opus and every other stage on Sonnet, as `AGENTS.md` says ([project-template ADR-0097](docs/decisions/project-template/0097-planning-runs-on-opus-and-every-other-stage-on-sonnet.md)), whose runs watch their own pull requests and fix what blocks them ([project-template ADR-0098](docs/decisions/project-template/0098-runs-watch-their-pull-requests-fix-what-blocks-them-and-run-independent-work-side-by-side.md)), whose `dotnet pack` fails with `PT0205` on a packable project without a description of its own, which both packages have ([project-template ADR-0205](docs/decisions/project-template/0205-a-package-without-a-description-of-its-own-fails-its-pack.md)), and whose `.github/workflows/raise-baseline.yml` writes a new major version's suppressions again and retires each earlier raise, for which `.github/workflows/publish.yml` lets it read pull requests; `CONTRIBUTING.md`, `docs/api-compatibility.md` and `docs/decisions/README.md` take the template's wording, and the update changes no behavior of the library.
- Updated the project from project-template v0.191.0 to v0.203.0, whose `.template/Test-MergeGate.ps1` counts a
  merge queue that merges one pull request at a time in place of the up-to-date requirement, ready for the merge
  queue `tools/Set-RepositoryBaseline.ps1` adds to every public repository's `Protect main` ruleset once each
  required check runs on `merge_group`, and whose `.template/find-merge-hotspots.mjs` lists the files merges into
  the default branch change most and conflict in
  ([project-template ADR-0904](docs/decisions/project-template/0904-a-public-repository-merges-through-a-merge-queue-and-a-high-churn-file-takes-the-paved-path.md));
  the template's new `required_checks` and `mutable_releases` answers let a repository's answers record every
  setting the baseline takes for it, and this project sets neither
  ([project-template ADR-0903](docs/decisions/project-template/0903-a-repositorys-answers-record-every-setting-the-baseline-takes-for-it.md)),
  `.github/workflows/code-review.yml` pins NCode Review v1.8.0, and the update changes no behavior of the library.
- Updated the project from project-template v0.203.0 to v0.205.0, whose commands run each stage on a general-purpose
  subagent on the model the stage's agent file names when a session's subagent tool can't start the repository's
  custom agents ([project-template#1110](https://github.com/NCodeGroup/project-template/issues/1110)), whose
  `/ship-plan` waits for a release workflow run still going on the merge commit before it tags or publishes
  ([project-template#1077](https://github.com/NCodeGroup/project-template/issues/1077)), whose
  `.template/check-markdown.mjs` skips a fenced block indented under a list item
  ([project-template#1105](https://github.com/NCodeGroup/project-template/issues/1105)), and whose
  `.template/Test-MergeGate.ps1` reads a `required_checks` answer that writes a comma in a check's name twice, which
  this project doesn't set
  ([project-template#1136](https://github.com/NCodeGroup/project-template/issues/1136)); the update changes no
  behavior of the library.
- Each guide on the documentation site lays out its pitfalls with the `Pitfalls` component of NCodeGroup/docs: each pitfall is a bold title, then what you write, what happens and what to write instead ([#108](https://github.com/NCodeGroup/PropertyBag/issues/108)).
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

### Fixed

- `publish.yml` names the default branch when it refuses a release tag whose commit isn't on it; the message left the branch out.

## [2.1.3] - 2026-11-30

### Changed

- Package validation compares each package with the published 2.1.2 package.
- Updated the project from project-template v0.111.3 to v0.112.2 (the Scorecard workflow, which runs Scorecard v5.7.0 and scores immutable releases, the `/best-practices` command, decision records [project-template ADR-0020](docs/decisions/project-template/0020-github-projects-are-scored-by-openssf-scorecard.md), [project-template ADR-0028](docs/decisions/project-template/0028-github-releases-are-immutable-and-their-tags-signed.md) and [project-template ADR-0139](docs/decisions/project-template/0139-releases-carry-build-provenance.md), and the template's update scripts), and the OpenSSF Best Practices pages cite the statements of `CONTRIBUTING.md` they rely on instead of its item numbers; the update changes no behavior of the library.
- Updated the project from project-template v0.112.2 to v0.145.0, which records its contribution policy, `curated`: issues and discussion are welcome, and code is by invitation while the design settles, as `README.md` and `CONTRIBUTING.md` say, and `docs/replies.md` holds the replies the maintainers post to people outside the project. The update also brings the CodeQL workflow, CI's .NET support and README layout checks, the README header the template renders and the template's commands and decision records; it changes no behavior of the library ([#80](https://github.com/NCodeGroup/PropertyBag/issues/80), [project-template ADR-0052](docs/decisions/project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md)).
- `CONTRIBUTING.md` says issues aren't assigned, so none is claimed, and an issue labeled `help wanted` is a maintainer's request for a pull request ([#80](https://github.com/NCodeGroup/PropertyBag/issues/80)).
- Updated the project from project-template v0.145.0 to v0.153.0, which brings a dev container ([project-template ADR-0062](docs/decisions/project-template/0062-a-projects-dev-container-is-set-up-as-copilots-runner-is.md)), the merge gate and dependency review workflows and CI's Markdown link check ([project-template ADR-0064](docs/decisions/project-template/0064-the-merge-gate-keeps-defects-off-the-default-branch-and-is-held-to-that-all-the-time.md)), a README layout check that fails on a gap, and the template's commands and decision records; it changes no behavior of the library.
- Each package's readme opens with the header the project template renders, the package id with its CI, target framework, documentation and license badges, and keeps its coverage badge below it; `README.md`'s `## Project` list opens with the template's list block ([project-template ADR-0061](docs/decisions/project-template/0061-a-librarys-package-readmes-and-project-list-are-template-owned-blocks.md)).
- The `nuget` environment takes release tags only and has no required reviewers, so a merged release publishes its packages with no approval after the merge: `GOVERNANCE.md`, `SECURITY.md`, `AGENTS.md`, `docs/architecture.md`, `docs/assurance-case.md` and `publish.yml`'s header say so ([project-template ADR-0135](docs/decisions/project-template/0135-packages-are-published-from-a-github-release-through-trusted-publishing.md)).

## [2.1.2] - 2026-11-22

### Changed

- Package validation compares each package with the published 2.1.1 package.
- The project keeps one owner and aims for the OpenSSF Best Practices passing level: `GOVERNANCE.md`, `ROADMAP.md` and `docs/best-practices-badge.md` say so, and the silver and gold criteria that ask for a second owner or the owner's confirmation of the organization's two-factor methods stay unmet ([#50](https://github.com/NCodeGroup/PropertyBag/issues/50), [ADR-1014](docs/decisions/1014-the-project-keeps-one-owner-and-aims-for-the-openssf-best-practices-passing-level.md)).
- Updated the project from project-template v0.111.0 to v0.111.3 (the `/best-practices` command, whose Branch-Protection row says the NCode Review Approver's approval meets the ruleset's required approval, and the template's update script); the update changes no behavior of the library ([#61](https://github.com/NCodeGroup/PropertyBag/issues/61)).
- `docs/best-practices-badge.md` cites the open issues labeled `good first issue` as the evidence for the OpenSSF Best Practices `small_tasks` criterion, in place of a closed one ([#63](https://github.com/NCodeGroup/PropertyBag/issues/63)).
- `CONTRIBUTING.md` says how to pick up an issue: one labeled `help wanted` is open to contributors outside the maintainers, who claim it with a comment, and one also labeled `good first issue` is a small task for a first contribution.
- Dependabot proposes no major update of the `Microsoft.Extensions.*` packages: their major moves with the target framework ([#70](https://github.com/NCodeGroup/PropertyBag/issues/70), [ADR-1015](docs/decisions/1015-the-packages-depend-on-their-target-frameworks-release-band.md)).

### Fixed

- The `net10.0` target of NCode.PropertyBag depends on `Microsoft.Extensions.DependencyInjection.Abstractions` 10.0.15, the band of its target framework, instead of 11.0.0, so an ASP.NET Core 10 application resolves the dependency-injection abstractions of its own shared framework ([#70](https://github.com/NCodeGroup/PropertyBag/issues/70), [ADR-1015](docs/decisions/1015-the-packages-depend-on-their-target-frameworks-release-band.md)).

## [2.1.1] - 2026-11-21

### Changed

- Package validation compares each package with the published 2.1.0 package.
- Updated the project from project-template v0.108.0 to v0.111.0 (workflow commands, the baseline workflow, decision records and documentation); the update changes no behavior of the library.
- NCode Review approves a clean pull request as the NCode Review Approver, whose approval meets the `main` ruleset's required approval ([project-template ADR-0036](docs/decisions/project-template/0036-a-required-approval-is-met-by-ncode-reviews-approver-app.md)).
- The `reproducible-build` job of `.github/workflows/ci.yml` packs every pull request and push to `main` twice with `.template/Test-ReproducibleBuild.ps1`, `.github/workflows/reproducible-build.yml` only rebuilds the newest release every Monday, and the packages' copyright, `Copyright © NCode Group` as before, comes from the template's `build/ProjectTemplate.props` ([ADR-1012](docs/decisions/1012-the-template-ci-job-builds-each-commit-twice-and-the-project-workflow-rebuilds-releases.md)).
- After each stable release, `raise-baseline.yml` pushes the branch that raises the package validation baseline and opens an issue whose link opens its pull request, instead of opening a draft pull request ([project-template ADR-0036](docs/decisions/project-template/0036-a-required-approval-is-met-by-ncode-reviews-approver-app.md)).
- The public constructor of `DefaultPropertyBagScope` throws `ArgumentNullException` for a `null` property bag, instead of failing later in `Dispose` ([#47](https://github.com/NCodeGroup/PropertyBag/issues/47)).

## [2.1.0] - 2026-11-20

### Added

- `GetValue`, `GetValueOrDefault` and `ContainsKey` on `IReadOnlyPropertyBag`; `GetValue` throws `KeyNotFoundException` naming the key when the bag holds no value for it ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).
- `TryAdd`, `GetOrAdd` and `TryRemove` on `IPropertyBag`, each composed from `TryGetValue` and a write ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).
- `ConcurrentPropertyBagDictionary`, a bag that is safe from several threads, with atomic `TryAdd`, `GetOrAdd` and `TryRemove`, and enumeration over a snapshot ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).
- `LayeredPropertyBag` and `CreateChild()`: a child bag that reads through to its parent, keeps its own writes and removals, and never writes the parent ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).
- `ReadOnlyPropertyBag` and `AsReadOnly()`: a read-only view that cannot be cast back to `IPropertyBag` ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).
- The guides "Layer a child bag over a parent" and "Share a bag across threads" on the documentation site, and sections on the read and write helpers and protected views ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).

### Changed

- `PropertyBagKey.ToString()` and `PropertyBagKey<T>.ToString()` return the name and the value type, such as `UserName (System.String)`, where they returned the struct's type name, such as `NCode.PropertyBag.PropertyBagKey` ([ADR-1011](docs/decisions/1011-new-capabilities-are-extension-members-and-new-types-and-the-interfaces-stay-unchanged-within-a-major-version.md)).
- Package validation compares each package with the published 2.0.2 package.

## [2.0.2] - 2026-11-20

### Added

- FsCheck property tests for `PropertyBagKey`, `PropertyBagKey<T>`, `PropertyBagDictionary` and the name-inferring `SetValue` and `TryGetValue` extensions, with a fixed seed so every run is deterministic; OpenSSF Scorecard's Fuzzing check counts them.
- `.github/workflows/reproducible-build.yml` packs every pull request and push to `main` twice, from checkouts in different folders, and every Monday rebuilds the newest release's tag and compares it with the packages attached to the release; `build/Compare-Packages.ps1` compares two folders of packages entry by entry, and the gate tests it offline ([#46](https://github.com/NCodeGroup/PropertyBag/issues/46), [ADR-1010](docs/decisions/1010-package-builds-are-reproducible-and-ci-compares-rebuilds-entry-by-entry.md)).
- The README shows the OpenSSF Best Practices badge of project 16954 ([#46](https://github.com/NCodeGroup/PropertyBag/issues/46)).
- `docs/assurance-case.md` lists the packages' inputs and the checks each makes, the assertions the tests run with, the regression tests of the scope fix and the reproducible-build evidence, and records a security review of the library and its release workflows; `docs/architecture.md` says the packages show people no text ([#46](https://github.com/NCodeGroup/PropertyBag/issues/46)).

### Changed

- Package validation compares each package with the published 2.0.1 package.
- Updated the project from project-template v0.104.0 to v0.108.0 (workflow commands, release rules and documentation); the update itself changes no behavior of the library.
- The packages' copyright is `Copyright © NCode Group`, without the year of the build, so a rebuild of a release's tag in a later year gives the same packages ([#46](https://github.com/NCodeGroup/PropertyBag/issues/46), [ADR-1010](docs/decisions/1010-package-builds-are-reproducible-and-ci-compares-rebuilds-entry-by-entry.md)).
- `GOVERNANCE.md` names the maintainer, @polewskm, and the owners of the organization and the packages ([#46](https://github.com/NCodeGroup/PropertyBag/issues/46)).

## [2.0.1] - 2026-11-20

### Added

- A documentation site at https://propertybag.ncode.io/, built from `docs/site/` by the shared NCodeGroup/docs toolchain: a quick start, a guide for each task, the concepts behind keys and the default bag, and an API map of every public member, which the gate checks against both `PublicAPI.Shipped.txt` files. `.github/workflows/docs.yml` builds it on every pull request and publishes it from `main` ([#37](https://github.com/NCodeGroup/PropertyBag/issues/37), [ADR-1005](docs/decisions/1005-the-documentation-site-is-narrative-guides-built-by-a-shared-toolchain-outside-this-repository.md), [ADR-1008](docs/decisions/1008-the-documentation-site-is-published-to-github-pages-from-the-default-branch.md), [ADR-1009](docs/decisions/1009-the-documentation-site-is-served-at-propertybag-ncode-io.md)).
- Every C# sample on the site is a compiled test in `tests/NCode.PropertyBag.Site.Tests` that uses only the public API, and the gate checks every sample's marker and key ([#37](https://github.com/NCodeGroup/PropertyBag/issues/37), [ADR-1006](docs/decisions/1006-site-samples-are-compiled-tests-in-a-project-of-their-own-included-by-key-when-the-site-is-built.md)).
- The gate compiles every example in the XML documentation of `src/` against both packages (`build/Test-XmlDocExamples.ps1`), so each example IntelliSense shows builds as written ([#37](https://github.com/NCodeGroup/PropertyBag/issues/37)).

### Changed

- Package validation compares each package with the published 2.0.0 package.
- Each package's project website on nuget.org is the documentation site, https://propertybag.ncode.io/, instead of the repository ([#37](https://github.com/NCodeGroup/PropertyBag/issues/37), [ADR-1009](docs/decisions/1009-the-documentation-site-is-served-at-propertybag-ncode-io.md)).
- The repository README and both package READMEs link to the documentation site ([#37](https://github.com/NCodeGroup/PropertyBag/issues/37)).
- The XML documentation of `IReadOnlyPropertyBag.Clone` says that how values are copied is up to the implementation, and that the default implementation clones each `ICloneable` value, as the README and the documentation site say; it described every copy as shallow.
- The README samples check is `build/Assert-Markdown.ps1`, which the gate tests offline first; it reads file names as git stores them and fails when git fails, where a failure read as "nothing changed" ([#37](https://github.com/NCodeGroup/PropertyBag/issues/37)).

## [2.0.0] - 2026-11-20

### Added

- Each package has its own README on nuget.org, and the README samples are compiled and run as tests, so each one builds as written ([ADR-1003](docs/decisions/1003-readme-samples-are-compiled-tests-that-markdownsnippets-copies-into-the-readmes.md)).
- Public API tracking with `PublicAPI.Shipped.txt` and `PublicAPI.Unshipped.txt` in each packable project.
- Each package is validated against version 1.2.0 on nuget.org when it is packed (`PackageValidationBaselineVersion`), so a binary-breaking change to the public API fails the pack.
- `CODE_OF_CONDUCT.md`, `GOVERNANCE.md`, `ROADMAP.md`, `docs/architecture.md` and `docs/assurance-case.md`.
- Each release's packages carry a signed build-provenance attestation: after the push to nuget.org, `.github/workflows/publish.yml` attaches the packages, the provenance file (`<tag>.intoto.jsonl`) and an SPDX SBOM (`<tag>.spdx.json`) to the GitHub release, and `gh attestation verify <package> --repo NCodeGroup/PropertyBag` checks a package ([#30](https://github.com/NCodeGroup/PropertyBag/issues/30)).
- After each stable release, CI opens a draft pull request that raises the package validation baseline to the released version ([#30](https://github.com/NCodeGroup/PropertyBag/issues/30)).
- `docs/assurance-case.md` states the security requirements, the threat model, the secure design principles applied and the weaknesses countered, and `docs/architecture.md` describes the components ([#31](https://github.com/NCodeGroup/PropertyBag/issues/31)).
- Code coverage: `./build/Test-Coverage.ps1` fails below 98% line or branch coverage and CI runs it on every pull request, and `.github/workflows/coverage.yml` publishes the report to Codecov from every push to `main`. The tests cover `PropertyBagFactory`, `DefaultRegistration`, scopes over a key that held a value, and an empty bag's enumeration and count.
- `./build/gate.ps1` checks that the READMEs' samples match the tests, then runs the Definition of Done, whose Format stage checks the formatting with CSharpier, pinned in `.config/dotnet-tools.json`; CI and the local gate run it.
- Each release's tag is signed with gitsign, and `SECURITY.md` says how to verify it ([#24](https://github.com/NCodeGroup/PropertyBag/issues/24)).

### Changed

- **Breaking:** `IPropertyBag.Set<T>(key, value)` is `IPropertyBag.SetValue<T>(key, value)`, and the extensions `Set<T>(value)` and `TryGet<T>(out value)` are `SetValue<T>(value)` and `TryGetValue<T>(out value)`; `TryGetValue` is in the new `ReadOnlyPropertyBagExtensions` class. Rename `Set` to `SetValue` and `TryGet` to `TryGetValue` at each call site ([ADR-1004](docs/decisions/1004-public-names-pass-the-naming-analyzers-without-suppressions.md)).
- **Breaking:** `DefaultPropertyBag` is `PropertyBagDictionary`; rename it where code names the type ([ADR-1004](docs/decisions/1004-public-names-pass-the-naming-analyzers-without-suppressions.md)).
- **Breaking:** `PropertyBagDictionary`, `DefaultPropertyBagFactory` and `DefaultPropertyBagScope` are sealed; compose them instead of deriving from them.
- `SetValue(value)`, `TryGetValue(out value)` and `AddPropertyBag()` throw `ArgumentNullException` for a `null` bag or service collection.
- The README is rewritten around the 2.0 API, with a usage section per feature and an API overview, and the package descriptions and tags describe each package.
- Updated the project from project-template v0.41.0 to v0.104.0 (build, analyzers, CI and documentation); the update itself changes no behavior of the library.
- `AssemblyVersion` moves only with the major version: it is `2.0.0.0` for every 2.x release, while `FileVersion` and `InformationalVersion` keep the exact version.
- Package and assembly versions come from `version.json` through Nerdbank.GitVersioning instead of the release tag: a release sets `version.json` to its version first, and CI refuses a release whose tag differs.
- The solution file is `NCode.PropertyBag.slnx`, and `dotnet build` no longer creates packages: `./build/dod.ps1` and CI pack with `dotnet pack` ([#29](https://github.com/NCodeGroup/PropertyBag/issues/29)).
- Each package's description and tags are set in its project file and describe that package, since the `project.props` files that held them were no longer imported; the project files keep only the settings `build/ProjectTemplate.props` doesn't make, and no file starts with a byte order mark ([#29](https://github.com/NCodeGroup/PropertyBag/issues/29)).
- The projects are in `src/` and the test project in `tests/`, the layout the project template gives .NET projects; moving them changes no package contents.
- Releases are tagged and published when their pull request merges, and the packages reach nuget.org through trusted publishing, with no stored API key, from `.github/workflows/publish.yml` after a maintainer approves the `nuget` environment; `.github/workflows/main.yml` and the `NUGET_APIKEY` secret it used are gone ([#24](https://github.com/NCodeGroup/PropertyBag/issues/24)).
- Every C# file starts with `// Copyright © NCode Group` and `// SPDX-License-Identifier: Apache-2.0` in place of the Apache license preamble, and CSharpier formats the code.
- `PropertyBagKey<T>` compares two keys by name, since both always have the type `T`; the result of `Equals` does not change.
- The project's icon is the NCode brand icon the other NCode packages carry.

### Removed

- **Breaking:** The `net8.0` target: both packages target `net10.0`, since .NET 8 is out of support. Applications on .NET 8 stay on 1.2.0 ([ADR-1002](docs/decisions/1002-the-packages-target-only-supported-lts-dotnet-versions.md)).

### Fixed

- **Breaking:** Disposing the scope that `PropertyBagDictionary.Scope` returns restores the value its key held before, as `IPropertyBag.Scope`, `IPropertyBagScope` and the README say, instead of removing the key; a key that held no value is still removed, and a second `Dispose` does nothing. Code that relied on the key being removed after a scope over an existing value calls `Remove` after disposing the scope ([ADR-1000](docs/decisions/1000-disposing-a-scope-restores-the-previous-value.md)).

## [1.2.0] - 2026-01-19

### Added

- `IPropertyBag.Set`, `IPropertyBag.Scope` and the `Set` extension accept `null` for reference types and nullable value types and store it explicitly, which differs from removing the key.

### Changed

- **Breaking:** `TryGetValue` and the `TryGet` extension return `true`, with a `null` value, for a key that holds `null`; before, they returned `false`. Check the value for `null` where a stored `null` should count as missing.

## [1.1.1] - 2026-01-18

### Fixed

- The `TryGet` extension's documentation example declares its variable before the call: an inline `out string? userName` declaration gives `CallerArgumentExpression` a key name other than the variable's.

## [1.1.0] - 2026-01-18

### Added

- Both packages target .NET 8.0 as well as .NET 10.0.

## [1.0.1] - 2026-01-18

### Fixed

- Both packages carry the NCode Group icon, which v1.0.0 left out because line-ending normalization had corrupted the image.

## [1.0.0] - 2026-01-18

### Added

- `NCode.PropertyBag.Abstractions`: `IPropertyBag`, `IReadOnlyPropertyBag`, `IPropertyBagScope`, the strongly typed keys `PropertyBagKey` and `PropertyBagKey<T>`, and the `Set` and `TryGet` extensions that name the key after the caller's argument expression.
- `NCode.PropertyBag`: `DefaultPropertyBag`, with lazy storage, scoped values and cloning, `DefaultPropertyBagScope`, the factories `IPropertyBagFactory`, `DefaultPropertyBagFactory` and `PropertyBagFactory`, and `AddPropertyBag()` for `Microsoft.Extensions.DependencyInjection`.
- Both packages target .NET 10.0.

[unreleased]: https://github.com/NCodeGroup/PropertyBag/compare/v2.2.1...HEAD
[2.2.1]: https://github.com/NCodeGroup/PropertyBag/compare/v2.2.0...v2.2.1
[2.2.0]: https://github.com/NCodeGroup/PropertyBag/compare/v2.1.3...v2.2.0
[2.1.3]: https://github.com/NCodeGroup/PropertyBag/compare/v2.1.2...v2.1.3
[2.1.2]: https://github.com/NCodeGroup/PropertyBag/compare/v2.1.1...v2.1.2
[2.1.1]: https://github.com/NCodeGroup/PropertyBag/compare/v2.1.0...v2.1.1
[2.1.0]: https://github.com/NCodeGroup/PropertyBag/compare/v2.0.2...v2.1.0
[2.0.2]: https://github.com/NCodeGroup/PropertyBag/compare/v2.0.1...v2.0.2
[2.0.1]: https://github.com/NCodeGroup/PropertyBag/compare/v2.0.0...v2.0.1
[2.0.0]: https://github.com/NCodeGroup/PropertyBag/compare/v1.2.0...v2.0.0
[1.2.0]: https://github.com/NCodeGroup/PropertyBag/compare/v1.1.1...v1.2.0
[1.1.1]: https://github.com/NCodeGroup/PropertyBag/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/NCodeGroup/PropertyBag/compare/v1.0.1...v1.1.0
[1.0.1]: https://github.com/NCodeGroup/PropertyBag/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/NCodeGroup/PropertyBag/releases/tag/v1.0.0
