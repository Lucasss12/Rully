<p align="center">
  <a href="https://github.com/Lucasss12/Rully/releases/latest"><img src="https://img.shields.io/github/v/release/Lucasss12/Rully" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT"></a>
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/changelog-keep%20a%20changelog-blue.svg" alt="Changelog"></a>
</p>

# 🦀 Rully

Terminal-first HTTP client: an interactive TUI over collections stored as plain `.http` files, so your API calls stay reviewable in Git.

<p align="center">
  <img src="docs/demo.png" alt="rully - the terminal HTTP client" width="800">
</p>

## Features

- **Interactive TUI** - collections tree, method + URL bar, tabs, scrolling response panel
- **Send from anywhere** - even a URL typed by hand, no collection needed; `x` cancels an in-flight request, a 60 s cap ends the hung ones
- **Environments** - `{{variables}}` interpolated from `.env` files, toggled with a keypress, secrets kept out of logs
- **Body types** - json (validated), text, form; auth as bearer, basic or api key
- **Git-friendly storage** - plain `.http` files, comments preserved on every save
- **Readable responses** - pretty-printed JSON, duration and size at a glance

## Install

**macOS - Homebrew**

```sh
brew install Lucasss12/tap/rully
```

**macOS & Linux - no prerequisites**

```sh
curl -fsSL https://raw.githubusercontent.com/Lucasss12/Rully/main/install.sh | sh
```

**Any OS - Rust required**

```sh
cargo install rully
```

**Windows - manual**

Grab the tarball from the [latest release](https://github.com/Lucasss12/Rully/releases/latest), extract `rully.exe` and add it to your `PATH`.

## Quick start

```sh
cd your-project
rully          # creates ./rully/ on first launch, then opens the TUI
```

From there:

1. Press `n` to create a collection, `n` again inside it to create a request
2. Press `e` to edit the URL, `m` to change the method
3. Press `s` to send - the response panel shows status, duration, size and the body
4. Switch between `Body` and `Headers` with the arrows, scroll with `↑`/`↓`
5. Press `ctrl+s` to save your edits back to the `.http` file

<!-- TODO: a short demo GIF once the flow is polished - asciinema + agg -->

## Key map

### Everywhere

| Key | Action |
|---|---|
| `h` / `l` | previous / next panel |
| `s` | send the request |
| `x` | cancel an in-flight request (shown in the header while sending) |
| `q` | quit |
| `esc` | back |

### The tree (left panel)

| Key | Action |
|---|---|
| `↑` / `↓` | move |
| `↵` | open a collection / load a request |
| `n` / `r` / `d` | new, rename, delete |
| `esc` | go back to the collections list |

### The request bar

| Key | Action |
|---|---|
| `m` | method menu |
| `e` | edit the URL |
| `c` | edit comments |
| `ctrl+s` | save |

### The request panel

| Key | Action |
|---|---|
| `←` / `→` | switch tabs (`Headers · Body · Auth`) |
| `e` | edit the current tab |
| `b` | body type menu (json, text, form, none) |
| `a` | auth type menu (bearer, basic, api key) |

### The response panel

| Key | Action |
|---|---|
| `←` / `→` | switch tabs (`Body · Headers`) |
| `↑` / `↓` | scroll |

### Environments

| Key | Action |
|---|---|
| `↑` / `↓` | move |
| `↵` | select an environment - `↵` on the active one deselects it |
| `e` | edit the environment file |
| `n` / `r` / `d` | new, rename, delete |

While editing, `esc` cancels and `ctrl+s` submits.

## Environments

Each workspace holds `*.env` files under `rully/`. Select one in the
Environments panel (the `●` marks the active one), and its variables
interpolate into URLs, headers and bodies at send time:

```
# rully/dev.env
base_url = https://api.example.com
token    = secret

# users/list.http
GET {{base_url}}/users
Authorization: Bearer {{token}}
```

An unresolved variable fails the send before any network call, with the name
of the variable and the environment in the error.

## Why `.http` files?

Requests are plain text files organized in `rully/collections/`:

```
GET https://api.example.com/users
Accept: application/json

# Comments stay intact
```

- **Reviewable** - a pull request shows exactly which API call changed, line by line
- **Shareable** - commit them with the code they test
- **Portable** - no lock-in: any editor can read them

## Development

```sh
cargo build                       # build
cargo run                         # run
cargo test                        # run all tests
cargo clippy --all-targets -- -D warnings  # lint (warnings = errors)
cargo fmt                         # format
```

## License

MIT - see [LICENSE](LICENSE).
