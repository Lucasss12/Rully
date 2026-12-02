# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [0.1.0] - 2026-11-30

### Added

- Interactive TUI over collections stored as plain `.http` files
  (create, rename, delete — collections and requests)
- Request editing: URL, method, headers, body (json/text/form),
  auth (bearer, basic, api key), comments preserved on save
- Send from the TUI: async execution, response panel with status,
  duration, size and pretty-printed JSON; `x` cancels an in-flight
  request; a 60 s cap ends hung ones
- Environments: `.env` files, `{{variable}}` interpolation,
  selection with toggle, in-TUI editor
- First save of a hand-typed URL through a collection picker
- Distribution: release binaries (macOS arm64 + Intel, static musl
  Linux, Windows), Homebrew tap auto-updated on release,
  `curl | sh` installer, CI on every push
