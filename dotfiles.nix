{ pkgs }:

{
  packages = with pkgs; [
    colordiff
    ncurses
    nettools
    screen
    tmux
    zsh
  ];

  files = {
    ".bash_aliases" = ./.bash_aliases;
    ".bash_exports" = ./.bash_exports;
    ".bash_profile" = ./.bash_profile;
    ".bash_wrappers" = ./.bash_wrappers;
    ".bashrc" = ./.bashrc;
    ".screenrc" = ./.screenrc;
    ".tmux.conf" = ./.tmux.conf;
    ".zshrc" = pkgs.writeText "zshrc" (builtins.replaceStrings
      [
        "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
        "/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
      ]
      [
        "${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
        "${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
      ]
      (builtins.readFile ./.zshrc));
  };

  vimrc = ./.vimrc;
  vimPlugins = with pkgs.vimPlugins; [
    ansible-vim
    ctrlp-vim
    nerdtree
    vim-airline
    vim-airline-themes
    vim-terraform
  ];
}
