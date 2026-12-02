{ pkgs }:

let
  runtimeDeps = with pkgs; [
    # Utilities.
    git
    ripgrep

    # Tree-sitter parser installation and compilation.
    tree-sitter
    curl
    gnutar
    gcc
    gnumake

    # Required by minimap-vim.
    code-minimap

    # Language servers.
    bash-language-server
    clang-tools
    ltex-ls-plus
    lua-language-server
    nixd
    rust-analyzer

    # Linters / formatters.
    shellcheck
    stylua
    prettier
  ];
in
pkgs.wrapNeovimUnstable pkgs.neovim-unwrapped {
  wrapRc = false;

  vimAlias = true;
  viAlias = true;

  withPython3 = false;
  withNodeJs = false;
  withPerl = false;
  withRuby = false;

  plugins = [];

  wrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (pkgs.lib.makeBinPath runtimeDeps)
  ];
}
