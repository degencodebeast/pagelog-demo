# pagelog-demo

A small demo project. It depends on two packages:

- `pagelog-test-package-harmless` at `^1.0.0` (a Pagelog test package, harmless)
- `axios` at `^1.13.5`

## Lockfile

`package-lock.json` locks axios and the test package at exactly 1.0.0 (real `resolved` and `integrity` from the registry, written by `./regen-lock.sh`).

## Publish 1.0.0 and regen the lock

1. Publish 1.0.0 from the test package folder:

   ```
   git -C <testpkg> checkout v1.0.0 && cd <testpkg> && npm publish
   ```

   Warning: push only the tag v1.0.0. Never run `git push --tags`: the tags v1.0.1 to v1.0.4 are later takes.

2. In this folder run `./regen-lock.sh`. It locks the test package at exactly 1.0.0 (real `resolved` and `integrity` from the registry), keeps `^1.0.0` in `package.json`, and fails unless axios is unchanged.
3. Commit the new lock.

## Connector rules

A private test target for Pagelog's pin-PR flow.

Pagelog's agent reaches this repo only through the Fly.io Sprites GitHub connector, with an endpoint allow list set outside the Sprite.

What the list allows: the agent can create branches and open pull requests in this repo.

What the list blocks: it cannot move `main`, merge a pull request, write files through the contents API, or reach any other repo of this account.

Pagelog's own code also requires branch names to start with `pagelog-`. That rule lives in code, not in the connector, because the branch name travels in the request body.
