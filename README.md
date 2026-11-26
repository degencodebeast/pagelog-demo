# pagelog-demo

A private test target for Pagelog's pin-PR flow.

Pagelog's agent reaches this repo only through the Fly.io Sprites GitHub connector, with an endpoint allow list set outside the Sprite.

What the list allows: the agent can create branches and open pull requests in this repo.

What the list blocks: it cannot move `main`, merge a pull request, write files through the contents API, or reach any other repo of this account.

Pagelog's own code also requires branch names to start with `pagelog-`. That rule lives in code, not in the connector, because the branch name travels in the request body.
