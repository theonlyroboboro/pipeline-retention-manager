# Pipeline Retention Manager

[![CI](https://github.com/theonlyroboboro/pipeline-retention-manager/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/theonlyroboboro/pipeline-retention-manager/actions/workflows/ci.yml)
[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=theonlyroboboro_pipeline-retention-manager&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=theonlyroboboro_pipeline-retention-manager)
[![Release](https://img.shields.io/github/v/release/theonlyroboboro/pipeline-retention-manager)](https://github.com/theonlyroboboro/pipeline-retention-manager/releases/latest)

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

The `SonarQube` workflow scans pushes to `main` and pull requests with SonarQube Cloud. It does not analyze PowerShell; the CI workflow checks that with PSScriptAnalyzer.

One-time setup:

1. Import this repository on https://sonarcloud.io.
2. Turn off *Automatic Analysis* for the project.
3. Add the repository secret `SONAR_TOKEN`.
4. Check that the organization and project key in `sonar-project.properties` match the project.
