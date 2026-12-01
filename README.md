# homebrew-pickbrain

Homebrew tap for [pickbrain](https://github.com/dropbox/witchcraft) — semantic search over your own Pi, Claude Code, Codex, Gemini, and Slack sessions.

## Install

```sh
brew install jacobgorm/pickbrain/pickbrain
```

This is a one-step install: it taps this repository and installs the formula in one command. After install, run:

```sh
pickbrain install
```

which installs the editor skills (Claude Code, Codex, Pi, Gemini) and registers the background watcher via launchd. No repo checkout and no Makefile required — it works against the Homebrew-managed binary directly.

## After install

- **First search** — run `pickbrain "query"` from the command line. It ingests and indexes your sessions on first run, then searches. `--ingest-only` ingests without searching, and `--watch` keeps a background process indexing as sessions land.
- **Session browser** — run `pickbrain` with no arguments.
- **MCP server** — run `pickbrain --mcp` to expose search over the Model Context Protocol.
- **Databases** — stored in `~/.pickbrain` by default (override with `PICKBRAIN_DIR`).
- **Upgrades** — handled by `brew upgrade pickbrain` thanks to the tap; the formula tracks the same release tarballs CI attaches to [witchcraft releases](https://github.com/dropbox/witchcraft/releases).

## Updating the formula

After a release on the witchcraft repo (see the release script there):

1. Bump the `version` line in `Formula/pickbrain.rb`.
2. Update the two `url` lines and two `sha256` values to the new release's assets (use the `.sha256` files attached to the release).
3. Commit and push. `brew audit --strict` and `brew style` are your checks before pushing:

```sh
brew style .
brew audit --strict --tap=jacobgorm/pickbrain pickbrain
```
