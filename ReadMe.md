# Pipeline Retention Manager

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

## Releasing

1. Raise `version` in `src/vss-extension.json`. If the task changed, also raise `version` in `src/tasks/RetentionLease/task.json`, otherwise agents keep the old task.
2. Merge to `main`.
3. Tag that commit with the same version and push the tag:

```
git tag <version>
git push origin <version>
```

The `Release` workflow builds the production package and creates a GitHub release with the `.vsix` attached.

4. Download the `.vsix` from the GitHub release and upload it to the **Pipeline Retention Manager** extension on https://marketplace.visualstudio.com/manage. The `-dev` package from the CI workflow cannot be uploaded there.

## Dependency updates

The [Renovate GitHub App](https://github.com/apps/renovate) opens pull requests for updates. Its configuration is in `renovate.json`.

## Contributing

Contributions are welcome! If you'd like to contribute, please open an issue to discuss your idea first, then submit a pull request with clear commit messages and a description of the change. For changes to the extension manifest or tasks, confirm compatibility with the Azure DevOps extension tooling and add any required documentation updates.
