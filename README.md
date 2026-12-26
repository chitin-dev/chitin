# chitin

<p align="center" name="markdown">
  <img src="assets/logo.svg" alt="chitin-dev" width="100" />
</p>

<p align="center">
  <a href="https://chitin-ide.dev">chitin-ide.dev</a> · <a href="#install">install</a> · <a href="https://chitin-ide.dev/docs/quick-start/">quick start</a> · <a href="https://chitin-ide.dev/docs/">docs</a>
</p>

---

## ✨ Features

**Chitin** is an agent-native computational chemistry and bioinformatics integrated
development suite.

See [ROADMAP.md](ROADMAP.md) for the project roadmap.

## ❄️ Development with Nix

The repository provides reproducible development shells for Rust/WGPU work
and documentation. Enter the default shell and run the same tasks used by CI:

```bash
nix develop
just ci
```

Use the specialised documentation shell when needed:

```bash
nix develop .#docs
```

The `LD_LIBRARY_PATH` cleanup is needed only when a host shell globally sets it;
mixing host libraries with Nix libraries can cause glibc symbol errors.

## 🔎 Exploring the code structure

Large crates such as `chitin-bio` have many modules, types, and functions. Use
these recipes instead of reading files one at a time:

```bash
# Hierarchical module tree with types, functions, and visibility
just modules chitin-bio

# Internal owns/uses graph rendered to target/graphs/chitin-bio.svg
just graph chitin-bio

# Focus one area, for example the structure model
just graph chitin-bio "structure::model::*"

# Clickable API docs with private items included
just rustdoc chitin-bio
```

`just graph` renders SVG through Graphviz and writes into `target/graphs/`; it is
not committed. `cargo-modules` is used from the Cargo bin directory when it is
installed, otherwise the recipe falls back to `nix shell
nixpkgs#cargo-modules`.
