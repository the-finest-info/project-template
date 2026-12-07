| Path | Toolchain profile |
|---|---|
| `.` (Swift, command line, macOS) | [swift-spm](.agents/skills/toolchain/swift-spm/PROFILE.md) |

The contract tasks are targets of the `Makefile` (`make check`); there is no `version` task (the version is the release tag) and no `dist` task (no release artifacts besides the documentation). The build jobs of the workflows run on macOS runners.
