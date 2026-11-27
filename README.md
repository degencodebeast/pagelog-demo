# pagelog-demo

A small demo project. It depends on two packages:

- `pagelog-test-package-harmless` at `^1.0.0` (a Pagelog test package, harmless)
- `axios` at `^1.13.5`

## Lockfile

`package-lock.json` locks axios. The test package entry is added by `./regen-lock.sh`, after the test package 1.0.0 is published. Before that step, the lock has no test package entry, and no entry is faked.

## Publish 1.0.0 and regen the lock

1. Publish 1.0.0 from the test package folder:

   ```
   git -C <testpkg> checkout v1.0.0 && cd <testpkg> && npm publish
   ```

   Warning: push only the tag v1.0.0. Never run `git push --tags`: the tags v1.0.1 to v1.0.3 are later takes.

2. In this folder run `./regen-lock.sh`. It locks the test package at exactly 1.0.0 (real `resolved` and `integrity` from the registry), keeps `^1.0.0` in `package.json`, and fails unless axios is unchanged.
3. Commit the new lock. In the same commit, remove the "Before that step" sentence above.
