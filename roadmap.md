# Rully Roadmap

Rully is a terminal API client written in Rust.

The TUI is the product: `rully` launches an interactive client over
collections stored as plain `.http` files under `rully/collections/`, so
they are reviewable in Git and shareable through pull requests.

The CLI is kept for scripting and CI (`rully run`, exit codes). It is
maintained, not developed — the TUI is where features land.

This project is a good excuse for me to build a project in Rust after finishing the book :)

## Legend

- [x] Completed
- [~] In progress
- [ ] Planned
- [-] Postponed or intentionally dropped

---

## Phase 0 - Project Setup

- [x] Initialize the Cargo project
- [x] Configure Git and `.gitignore`
- [x] Add the `rully` binary
- [x] Add basic CLI arguments
- [x] Add `--help`
- [x] Add `--version`

---

## Phase 1 - Basic HTTP Client

- [x] Send an HTTP request
- [x] Support `GET`
- [x] Accept a URL argument
- [x] Display the HTTP status
- [x] Display the response body
- [x] Display the response time
- [x] Handle basic network errors

---

## Phase 2 - Complete HTTP Requests

### HTTP Methods

- [x] `GET`
- [x] `POST`
- [x] `PUT`
- [x] `PATCH`
- [x] `DELETE`

### Headers

- [x] Custom headers
- [x] Multiple headers
- [x] Authorization headers
- [x] `Content-Type` header

### Query Parameters

- [x] Query parameters
- [x] Multiple parameters
- [x] Proper value encoding

### Request Body

- [x] Raw request body with `--body`
- [x] JSON request body validation
- [x] Request body from a file with `--body-file`

---

## Phase 3 - CLI Output

**Goal:** make responses readable without coupling the HTTP engine to terminal output.

- [x] Display the status code and status text
- [x] Display the response time
- [x] Display the response size
- [x] Add verbose mode
- [x] Display request headers in verbose mode
- [x] Display response headers in verbose mode
- [x] Display the `Content-Type` in the summary
- [x] Pretty-print JSON responses
- [x] Preserve raw output for other content types
- [x] Improve Clap help and error messages

---

## Phase 4 - Reliable Errors

**Goal:** provide clear errors and consistent exit codes.

- [x] Create an application error type
- [x] Distinguish CLI, URL, network, and response errors
- [x] Handle invalid URLs
- [x] Handle DNS and connection failures
- [x] Handle timeouts
- [x] Handle invalid request bodies
- [x] Handle missing files
- [x] Return a non-zero exit code on failure
- [x] Avoid exposing unnecessary implementation details

---

## Phase 5 - Core Architecture

**Goal:** separate the HTTP engine from the CLI so it can be reused by the TUI.

- [x] Extract CLI parsing from `main.rs`
- [x] Extract HTTP request execution
- [x] Create `Request` and `Response` models
- [x] Preserve status, headers, body, size, and duration
- [x] Return structured errors
- [x] Keep terminal output out of the core
- [x] Keep the core independent from Clap and Ratatui
- [x] Reduce `main.rs` to application orchestration

---

## Phase 6 - Quality and MVP

- [x] Add HTTP integration tests
- [x] Test requests and responses with a local server
- [x] Test the main error cases
- [x] Pass `cargo fmt`
- [x] Pass `cargo clippy -- -D warnings`
- [x] Pass `cargo test`

The MVP should provide:

- [x] `GET` and `POST` requests
- [x] Custom headers
- [x] Request bodies
- [x] Status and response time
- [x] Basic JSON formatting
- [x] Clear basic error handling

---

## Phase 7 - Collections

- [x] Define a human-readable, Git-friendly request file format
- [x] Save requests
- [x] Load requests
- [x] Update requests
- [x] Delete requests
- [x] Organize requests into collections
- [x] Execute saved requests

---

## Phase 8 - TUI Skeleton

**Goal:** a launchable TUI over features that already exist. Nothing new is
introduced here, so nothing here can surprise us.

- [x] Add `ratatui`, keep the core independent of it
- [x] Build the test harness first: synthesised key events, assertions
      against the `TestBackend` buffer
- [x] Launch the TUI with `rully`
- [x] Render the collections tree
- [x] Load a request on selection
- [x] Display method, URL, headers and body read-only

---

## Phase 9 - TUI Editor

**Goal:** the point where the remaining features get demanded by a screen
rather than by a plan.

- [x] Body types: json, text, form, none
- [x] Auth: bearer, basic, api key — and where it lives in `.http`
- [x] Edit URL and method
- [x] Edit headers, body and auth
- [x] Save back to `.http`, keeping comments intact
- [x] Initialize a missing workspace on first TUI launch
- [x] Create a new collection (top level for now)
- [x] Rename a collection
- [x] Delete an empty collection
- [x] Create a new request from zero
- [x] Rename a request
- [x] Delete a request

---

## Phase 10 - TUI Send

**Goal:** make the response panel real: the TUI executes a request and
renders the result. Environments will need this to matter.

- [x] Choose and wire a send key binding
- [x] Switch the event loop to `event::poll` with a response channel
- [x] Spawn requests and receive responses asynchronously
- [x] Track sending state: in flight, response, error
- [x] Render status, duration, headers and body in the response panel
- [x] Pretty-print JSON responses in the TUI
- [x] Display errors in the response panel
- [x] Handle quit while a request is in flight
- [x] Test state transitions with the TestBackend harness

---

## Phase 11 - Environments

- [x] Define variables
- [x] Interpolate variables in requests
- [x] Add environment files
- [x] Select an environment
- [x] Support a default environment
- [x] Protect secrets from logs and normal output
- [x] Create, rename and delete environments from the TUI
- [x] Edit environment variables from the TUI

## Pre-distribution

**Goal:** everything the V1 needs before the release pipeline runs.
Phase 12 below is session C.

### Session A - Repo hygiene

- [x] Choose a license (MIT chosen) and add the `LICENSE` file
- [x] Write the README: pitch, installation, quick start
- [ ] system of changelog
- [x] Document the key map (it lives in `keys.rs`: `s send`, `h/l panels`,
      `esc back`, `x cancel`, `e/b/a/c` edition…)
- [x] Clean up the repo root: stray `test.json` removed, `.DS_Store` already ignored
- [x] Add `[profile.release]` to `Cargo.toml` (`lto`, `strip`,
      `codegen-units = 1`) — release binary 7.3 MB → 5.3 MB

### Session B - Robustness audit

- [ ] Narrow terminal: the layout degrades gracefully instead of breaking
- [ ] Resize while the TUI is running
- [ ] Combined states: `q` inside a prompt, quit while sending, `esc`
      everywhere
- [ ] Exotic responses: binary body, non-UTF8, duplicate headers

## Phase 12 - Distribution

**Goal:** a V1 usable personally, then published.

- [x] Add a README
- [x] Document installation
- [x] Document the key map
- [x] Add automated builds (CI runs fmt, clippy and tests on every push)
- [x] Publish binaries for macOS (arm64 + Intel), static musl Linux, and
      Windows (untested — feedback welcome)
- [x] Prepare GitHub releases (tag-driven workflow, `releases/latest`,
      sha256 checksums)
- [x] Evaluate crates.io and Homebrew distribution (crates.io deferred to
      the V1; the Homebrew tap is live)
- [x] Publish a Homebrew tap with the formula auto-updated on release
      (`brew install Lucasss12/tap/rully`)
- [x] Add a `curl | sh` install script for macOS and Linux, with checksum
      verification and PATH setup
- [ ] Publish on crates.io (at the V1: `cargo login`, then `cargo publish`)

---

## Later

- [ ] Request history

Once the TUI is stable, the CLI reduces to `rully run <path>` for CI.
