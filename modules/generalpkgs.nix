{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # Applications
    btop
    fastfetch
    fetch
    neovim
    yazi
    inputs.kwall.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Tools
    chafa
    fd
    ffmpeg
    fish
    fzf
    git-lfs
    imagemagick
    jq
    mpv
    mupdf
    ripgrep
    tree
    zsh-autosuggestions
    zsh-syntax-highlighting

    # Development
    nixd
    nodejs
    pyright
    ruff
    tree-sitter
    uv

    # Fonts
    fira-code
    geist-font
    jetbrains-mono
    nerd-fonts.symbols-only
  ];
}
