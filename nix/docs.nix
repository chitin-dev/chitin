{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    git
    just
    cargo
    rustc
    typst
  ];
  shellHook = ''
    unset LD_LIBRARY_PATH LD_PRELOAD NIX_LD NIX_LD_LIBRARY_PATH
    # `cargo install` writes here, and Shiroa is not packaged in nixpkgs.
    export PATH="$HOME/.cargo/bin:$PATH"
    if ! command -v shiroa >/dev/null 2>&1; then
      echo "Chitin documentation shell"
      echo "Shiroa is not installed. Run: just docs-install"
    fi
  '';
}
