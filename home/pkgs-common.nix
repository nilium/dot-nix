configure:
inputs@{ pkgs, ... }:
let
  config = configure inputs;
in
{
  home.packages = (config.extraPackages or [ ]) ++ [
    pkgs.coreutils

    pkgs.age
    pkgs.alejandra
    pkgs.bmake
    pkgs.bottom
    pkgs.curl
    pkgs.entr
    pkgs.fd
    pkgs.ffmpeg
    pkgs.mpv
    pkgs.fzf
    pkgs.gh
    pkgs.git
    pkgs.gnumake
    pkgs.gnused
    pkgs.gnutar
    pkgs.graphviz
    pkgs.gron
    pkgs.jq
    pkgs.just
    pkgs.killall
    pkgs.miller
    pkgs.nil
    pkgs.ripgrep
    pkgs.socat
    pkgs.tokei
    pkgs.tree
    pkgs.unzip
    pkgs.wget
    pkgs.watch

    # Compilers
    pkgs.crystal
    pkgs.go
    pkgs.gopls
    pkgs.rustup
    pkgs.uiua
    (pkgs.python3.withPackages (py: [
      py.pip
    ]))
    pkgs.uv
    pkgs.perl5
    pkgs.perl5Packages.PodPerldoc
    pkgs.rakudo
    pkgs.zef
    pkgs.zigpkgs."0.15.2"
  ];
}
