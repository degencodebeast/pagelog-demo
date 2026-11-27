# pagelog-demo

A small demo project. It depends on two packages:

- `pagelog-test-package-harmless` at `^1.0.0` (a Pagelog test package, harmless)
- `axios` at `^1.13.5`

## Lockfile status

`package-lock.json` locks axios only. The test package is not published yet, so its entry cannot be resolved. No entry is faked.

## Step after the test package 1.0.0 is published

Run `./regen-lock.sh`. It resolves the test package entry (version 1.0.0, real `resolved` and `integrity` values from the registry) and keeps the axios lock. Then check that `package-lock.json` lists `node_modules/pagelog-test-package-harmless` at 1.0.0 and axios unchanged, and commit.
