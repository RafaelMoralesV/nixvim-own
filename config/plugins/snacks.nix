let
  # Keymap that calls a Snacks function, e.g. (snack "<leader>ff" "picker.files()" "Find files").
  snack = key: call: desc: {
    mode = "n";
    inherit key;
    action.__raw = "function() Snacks.${call} end";
    options.desc = desc;
  };
in
{
  dependencies = {
    lazygit.enable = true;
    ripgrep.enable = true;
    fd.enable = true;
  };

  plugins.snacks = {
    enable = true;

    settings = {
      picker = {
        enabled = true;
        # Ported from telescope's file_ignore_patterns (now matched at any depth, not just the root).
        sources =
          let
            exclude = [ "output/" "data/" "*.ipynb" ];
          in
          {
            files = { inherit exclude; };
            grep = { inherit exclude; };
          };
      };

      lazygit.enabled = true;

      # Same floating look as the old floaterm.
      terminal.win = {
        position = "float";
        width = 0.8;
        height = 0.8;
      };

      dashboard = {
        enabled = true;
        sections = [
          { section = "header"; }
          { section = "keys"; gap = 1; padding = 1; }
          { section = "recent_files"; icon = " "; title = "Recent Files"; indent = 2; padding = 1; }
        ];
        preset = {
          header = ''
            ███╗   ██╗██╗██╗  ██╗██╗   ██╗██╗███╗   ███╗
            ████╗  ██║██║╚██╗██╔╝██║   ██║██║████╗ ████║
            ██╔██╗ ██║██║ ╚███╔╝ ██║   ██║██║██╔████╔██║
            ██║╚██╗██║██║ ██╔██╗ ╚██╗ ██╔╝██║██║╚██╔╝██║
            ██║ ╚████║██║██╔╝ ██╗ ╚████╔╝ ██║██║ ╚═╝ ██║
            ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝'';
          keys = [
            { icon = " "; key = "f"; desc = "Find File"; action = ":lua Snacks.picker.files()"; }
            { icon = " "; key = "n"; desc = "New File"; action = ":ene | startinsert"; }
            { icon = " "; key = "g"; desc = "Find Text"; action = ":lua Snacks.picker.grep()"; }
            { icon = " "; key = "r"; desc = "Recent Files"; action = ":lua Snacks.picker.recent()"; }
            { icon = " "; key = "q"; desc = "Quit"; action = ":qa"; }
          ];
        };
      };
    };
  };

  keymaps = [
    # Pickers (same keys as the old telescope setup)
    (snack "<leader>ff" "picker.files()" "Find files")
    (snack "<leader>fw" "picker.grep()" "Live grep")
    (snack "<C-f>" "picker.grep()" "Live grep")
    (snack "<leader>b" "picker.buffers()" "Buffers")
    (snack "<leader>fh" "picker.help()" "Help tags")
    (snack "<leader>fd" "picker.diagnostics()" "Diagnostics")
    (snack "<C-p>" "picker.git_files()" "Git files")
    (snack "<leader>p" "picker.recent()" "Recent files")
    (snack "<leader>ft" "picker.todo_comments()" "TODO comments")

    (snack "<leader>gg" "lazygit()" "LazyGit")

    # <F7> toggles the floating terminal from normal and terminal mode, like floaterm did.
    ((snack "<F7>" "terminal.toggle()" "Toggle terminal") // { mode = [ "n" "t" ]; })
  ];
}
