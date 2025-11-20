{ pkgs, ... }:
let
  inherit (pkgs) lib;

  uiua-tree-sitter = {
    owner = "shnarazk";
    repo = "tree-sitter-uiua";
    rev = "0da15357bc1179b187018131dc20c2395e77ce71";
    hash = "sha256-LzMKUE4cXQXFValabbkLO3rz0A/+3Sm1Fc/OH0Ag4qI=";
  };

  tabs = {
    tab-width = 8;
    unit = "\t";
  };

  spaces = spaces: {
    tab-width = spaces;
    unit = lib.concatStrings (lib.replicate spaces " ");
  };

  languages = {
    language = [
      {
        name = "go";
        indent = tabs;
        text-width = 80;

        language-servers = [
          "gopls"
        ];
      }
      {
        name = "gomod";
        indent = tabs;

        language-servers = [
          "gopls"
        ];
      }
      {
        name = "gowork";
        indent = tabs;

        language-servers = [
          "gopls"
        ];
      }
      {
        name = "git-commit";
        comment-token = ";";
        indent = spaces 4;
        language-servers = [
        ];
      }
      {
        name = "python";
        auto-format = true;
        language-servers = [
          "ty"
          "ruff"
          "jedi"
          "pylsp"
        ];
      }
      {
        name = "nix";
        formatter.command = "${pkgs.nixfmt-rfc-style}/bin/nixfmt";
        language-servers = [
          "nil"
        ];
        auto-format = true;
      }
      {
        name = "rust";
        language-servers = [
          "rust-analyzer"
        ];
      }
      {
        name = "uiua";
        scope = "source.uiua";
        file-types = [ "ua" ];
        shebangs = [ "uiua" ];
        injection-regex = "uiua";
        formatter = {
          command = "uiua";
          args = [
            "fmt"
            "--io"
          ];
        };
        auto-format = true;
        language-servers = [ "uiua" ];
        comment-tokens = "#";
        indent = spaces 4;
      }
    ];

    grammar = [
      {
        name = "uiua";
        source = {
          git = "https://github.com/${uiua-tree-sitter.owner}/${uiua-tree-sitter.repo}";
          inherit (uiua-tree-sitter) rev;
        };
      }
    ];

    language-server.uiua = {
      command = "uiua";
      args = [ "lsp" ];
    };

    language-server.rust-analyzer.config = {
      files.exclude = [
        ".direnv"
        ".jj"
        ".git"
        "_temp"
        ".temp"
        "_misc"
      ];
    };

    language-server.gopls.config = {
      source.organizeImports = true;
      ui.diagnostic.staticcheck = true;
      hints = {
        compositeLiteralFields = true;
        compositeLiteralTypes = true;
        assignVariableTypes = true;
        parameterNames = true;
        rangeVariableTypes = true;
      };
    };
  };
in
{
  programs.helix.languages = languages;
  xdg.configFile."helix/runtime/queries/uiua".source =
    "${pkgs.fetchFromGitHub uiua-tree-sitter}/queries";
}
