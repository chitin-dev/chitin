# Chitin developer and CI command shortcuts.
#
# Keep recipes as thin wrappers around Cargo and documentation commands. CI should use
# the same recipes as local development so that the two paths cannot drift.

default:
  @just --list

fmt:
  cargo fmt --all

fmt-check:
  cargo fmt --all --check

check:
  cargo check --workspace --locked

clippy:
  cargo clippy --workspace --all-targets --locked -- -D warnings

test:
  cargo test --workspace --locked

databases-test:
  cargo test -p chitin-databases --features test-support --locked

# The Rust workflow intentionally mirrors .github/workflows/check.yml.
ci: fmt-check check clippy test databases-test

verify: fmt-check check clippy test databases-test

bio-test:
  cargo test -p chitin-bio --locked

bio-online:
  cargo test -p chitin-bio --test rcsb_online downloads_configured_structures_and_parses_them -- --ignored --nocapture

# Parse flat PDB/mmCIF fixtures without network access.
bio-local path="crates/chitin-bio/tests/fixtures/rcsb":
  CHITIN_BIO_FIXTURE_ROOT="{{path}}" cargo test -p chitin-bio --test rcsb_local -- --nocapture

# Requires the ignored local PDBx dictionary beside the generated schema.
generate-mmcif-schema:
  cargo run -p chitin-mmcif-schema --locked
  rustfmt --edition 2024 crates/chitin-bio/src/structure/mmcif/schema.rs

desktop path=".":
  cargo run -p chitin-desktop -- "{{path}}"

# Launch the native PTY and VT-emulation integration example.
terminal-debug path=".":
  cargo run -p chitin-desktop --example terminal-debug -- "{{path}}"

# Rebuild the browser WASM package before starting Vite's development server.
browser-dev:
  pnpm --dir browser wasm:build
  pnpm --dir browser dev

wgpu-example path="." *args:
  cargo run --example chitin-wgpu-desktop -- "{{path}}" {{args}}

msms-debug path="structure.cif" *args:
  cargo run --release --example msms-debug -- "{{path}}" {{args}}

showcase:
  cargo run -p chitin-ui --example primitive-showcase

cli *args:
  cargo run -p chitin -- {{args}}

docs-build:
  shiroa build --mode dyn-paged --path-to-root /chitin/ docs

docs-serve:
  shiroa serve --mode dyn-paged docs

# Compile one standalone principle report under reports/.
report path:
  typst compile --root . "{{path}}"

# Install the documentation generator used by `docs-build` and `docs-serve`.
docs-install:
  cargo install --git https://github.com/Myriad-Dreamin/shiroa --locked shiroa

build-desktop-release:
  cargo build -p chitin-desktop --profile release-size --locked

# Compare against ordinary release without changing application features.
benchmark-release-profiles:
  cargo run -p chitin-release-audit --locked -- measure

build-cli-release:
  cargo build -p chitin --release --locked

build-release: build-desktop-release build-cli-release

# Print one crate's module/type/function tree.
modules crate="chitin-bio":
  #!/usr/bin/env bash
  set -euo pipefail
  if [[ "{{crate}}" == -* ]]; then
    echo "usage: just modules <crate>" >&2
    exit 2
  fi
  if command -v cargo-modules >/dev/null 2>&1; then
    exec cargo modules structure --package {{crate}} --lib
  fi
  exec nix shell nixpkgs#cargo-modules -c cargo modules structure --package {{crate}} --lib

# Render one crate's own/dependency graph as SVG (writes into target/graphs).
# Usage: just graph chitin-bio structure::model::*
graph crate="chitin-bio" focus="":
  #!/usr/bin/env bash
  set -euo pipefail
  if [[ "{{crate}}" == -* ]]; then
    echo "usage: just graph <crate> [focus]" >&2
    exit 2
  fi
  mkdir -p target/graphs
  focus_args=()
  if [[ -n "{{focus}}" ]]; then
    focus_args=(--focus-on "{{replace(crate, "-", "_")}}::{{focus}}")
  fi
  if command -v cargo-modules >/dev/null 2>&1; then
    run=(cargo modules)
  else
    run=(nix shell nixpkgs#cargo-modules -c cargo modules)
  fi
  "${run[@]}" dependencies \
    --package {{crate}} --lib \
    --no-externs --no-sysroot --no-uses --no-fns --no-traits \
    "${focus_args[@]}" \
    | dot -Tsvg > "target/graphs/{{crate}}.svg"
  echo "wrote target/graphs/{{crate}}.svg"

# Build clickable API docs for one crate, including private items.
# Output: target/doc/<crate>/index.html
rustdoc crate="chitin-bio":
  cargo doc --package {{crate}} --no-deps --document-private-items --offline
  @echo "wrote target/doc/{{replace(crate, "-", "_")}}/index.html"
