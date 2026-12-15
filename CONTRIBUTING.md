# Contributing

Thanks for considering a contribution.

## Development setup

```bash
npm ci
./scripts/check.sh
OBSIDIAN_VAULT_ROOT="/path/to/your/vault" npm run install:vault
```

For manual testing, build the plugin and install the release assets into an Obsidian vault:

```text
.obsidian/plugins/ango-companion/
```

Reload Obsidian and enable **AnGo Companion** in **Settings -> Community plugins**.

`./scripts/check.sh` is the one local check: manifest and version rules, a clean `npm ci`, build, the official Obsidian lint, bundle and privacy scans, and the type check. It checks the working tree, so commit first. Enable the pre-push hook once per clone:

```bash
git config core.hooksPath .githooks
```

The plugin is deprecated, so the check's warning about fixed colours in `styles.css` is accepted rather than reworked.

## Design constraints

- Keep the plugin read-only.
- Do not create, modify, fix, stage, or commit vault files.
- Keep spawned validation commands explicit and visible in the output pane.
- Avoid runtime dependencies unless they are clearly needed.
- Prefer Obsidian-native DOM APIs and small, focused changes.
- Keep vault-specific defaults configurable where possible.

## Pull requests

Please include:

- what changed
- why it changed
- screenshots for visible UI changes
- the result of `./scripts/check.sh`
