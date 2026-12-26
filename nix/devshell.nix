{ pkgs, platform }:

pkgs.mkShell {
  packages = with pkgs; [
    cargo
    clippy
    git
    just
    nodejs
    pnpm
    pkg-config
    rustc
    rustfmt
    typst
    wasm-pack
    zenity
  ];
  buildInputs = platform;
  shellHook = ''
    unset LD_LIBRARY_PATH LD_PRELOAD NIX_LD NIX_LD_LIBRARY_PATH
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath platform}"
    # Editors resolve standard-library definitions from the rust-src matching
    # the toolchain. Without it rust-analyzer loads only metadata and cannot
    # jump to `std` items such as `std::path::Path` or `std::sync::Arc`.
    export RUST_SRC_PATH="${pkgs.rustPlatform.rustLibSrc}"
    echo "Chitin development shell"
    echo "Run: just ci"
  '';
}
