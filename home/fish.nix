{ pkgs, ... }:
{
  imports = [ ../fish/default.nix ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fish = {
    enable = true;

    # Custom plugins.
    cz-fg.enable = true;
    ep.enable = true;

    functions.fish_greeting = "";
    interactiveShellInit = ''
      fish_add_path -p --move "$(${pkgs.ruby}/bin/gem environment user_gemdir)/bin"
      fish_add_path -p --move "$HOME/.cargo/bin"
      fish_add_path -p --move "$HOME/go/bin"
      fish_add_path -p --move "$HOME/bin"

      set -g -x SWIFTLY_HOME_DIR $HOME/.swiftly
      test -r $SWIFTLY_HOME_DIR/env.fish
      and source $SWIFTLY_HOME_DIR/env.fish

      set -g -x OLLAMA_API_BASE 'http://127.0.0.1:11434'
      # set -g -x AIDER_MODEL ollama_chat/hf.co/unsloth/Qwen3-Coder-30B-A3B-Instruct-GGUF:UD-Q4_K_XL
      set -g -x AIDER_DARK_MODE 1
      set -g -x AIDER_ANALYTICS_DISABLE 1
      set -g -x COLORTERM truecolor
      set -g -x EDITOR hx
    '';
  };
}
