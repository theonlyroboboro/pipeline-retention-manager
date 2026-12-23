# Pipeline Retention Manager

[![CI](https://github.com/theonlyroboboro/pipeline-retention-manager/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/theonlyroboboro/pipeline-retention-manager/actions/workflows/ci.yml)
[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=theonlyroboboro_pipeline-retention-manager&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=theonlyroboboro_pipeline-retention-manager)
[![Release](https://img.shields.io/github/v/release/theonlyroboboro/pipeline-retention-manager)](https://github.com/theonlyroboboro/pipeline-retention-manager/releases/latest)

## Prerequisites

| Tool | Needed for |
|---|---|
| [Node.js](https://nodejs.org) 24 | Building the package |
| [tfx-cli](https://github.com/microsoft/tfs-cli) | Building the `.vsix`: `npm install -g tfx-cli` |
| [PowerShell 7](https://learn.microsoft.com/powershell/scripting/install/installing-powershell) | The task script and the tests |
| Pester 5 | Optional, to run the tests locally: `Install-Module Pester -MinimumVersion 5.0 -Scope CurrentUser -Force -SkipPublisherCheck` |
| PSScriptAnalyzer | Optional, to lint locally: `Install-Module PSScriptAnalyzer -Scope CurrentUser` |

## Building package

prerequisite

```
npx tfx-cli extension create
```

### Building dev package:

```
tfx extension create --manifest-globs vss-extension-dev.json

```

### Building package:

```
tfx extension create --manifest-globs vss-extension.json

```

## Contributing

Contributions are welcome! If you'd like to contribute, please open an issue to discuss your idea first, then submit a pull request with clear commit messages and a description of the change. For changes to the extension manifest or tasks, confirm compatibility with the Azure DevOps extension tooling and add any required documentation updates.

## Code analysis

The `SonarQube` workflow scans pushes to `main` and pull requests with SonarQube Cloud. Before the scan it runs the Pester tests and reports their coverage. The CI workflow also checks the PowerShell script with PSScriptAnalyzer.

To run the tests locally (needs Pester 5 and PowerShell 7):

```
./tests/Invoke-Tests.ps1
```

One-time setup:

1. Import this repository on https://sonarcloud.io.
2. Turn off *Automatic Analysis* for the project.
3. Add the repository secret `SONAR_TOKEN`.
4. Check that the organization and project key in `sonar-project.properties` match the project.
