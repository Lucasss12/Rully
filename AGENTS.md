# Rully

Rully is a terminal-first HTTP client written in Rust.

`rully` launches an interactive TUI over collections stored as plain `.http` files under `rully/collections/`. The CLI was dropped: the TUI is the product, and requests stay reviewable in Git.

The goal is to build a small, useful developer tool while learning idiomatic Rust through real-world development.

See [ROADMAP.md](./roadmap.md) for the planned features and project phases.

## Commands

```sh
cargo build                       # build
cargo run                         # run
cargo test                        # run all tests
cargo test --test http            # run only the integration tests
cargo test --test http NAME       # run a single integration test
cargo clippy --all-targets -- -D warnings  # lint (warnings = errors)
cargo fmt                         # format
```

## Commit Convention

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <description>
```

Types:
- `feat` — new feature
- `fix` — bug fix
- `refactor` — code change that neither fixes a bug nor adds a feature
- `docs` — documentation only
- `chore` — build, CI, dependencies, or other maintenance
- `test` — adding or updating tests

Examples:
```
feat: add request body parsing
fix: handle empty response headers
refactor: extract header validation into its own module
chore: add GitHub Actions CI
```

## Releases

Releases are explicit and driven by tags — pushing to `main` never publishes
anything, it only runs the CI.

```sh
# 1. Bump the version in `Cargo.toml`, then commit the bump
git commit -am "chore: release v0.1.0"

# 2. Tag that commit and push the tag: this triggers the release workflow
git tag v0.1.0
git push origin v0.1.0
```

- The `Release` workflow builds the binary for macOS (arm64 + Intel), static
  musl Linux and Windows, then attaches the tarballs and sha256 checksums to
  a GitHub Release. `releases/latest` always points at the newest tag.
- Keep the `Cargo.toml` version and the tag in sync: the tag must point at
  the commit that carries the bump, so `rully --version` matches the release.
- A botched release can be deleted and re-tagged. A published crates.io
  version cannot — publishing there is deliberately deferred until the V1:
  `cargo login <token>` once, then `cargo publish` right after the tag.
- Update `CHANGELOG.md` by hand before tagging: move the `Unreleased`
  notes into a versioned section.

## Development Rules

* Prefer simple, idiomatic Rust.
* Avoid premature abstractions.
* Avoid unnecessary dependencies.
* Do not implement future roadmap features unless explicitly requested.
* Keep changes focused on the requested feature.
* Prefer borrowing over unnecessary cloning.
* Avoid `unwrap()` and `expect()` unless the invariant is genuinely guaranteed.
* Use `Result` and `Option` appropriately.
* Do not clone values just to satisfy the borrow checker without understanding why.
* Explain non-obvious Rust patterns when introducing them.
