{
  plugins = {
    lsp-format.enable = true;
    lsp-status.enable = true;
    lsp-lines = {
      enable = true;
      autoLoad = true;
    };

    lsp = {
      enable = true;

      keymaps = {
        silent = true;
        diagnostic = {
          # Navigate in diagnostics
          "<leader>k" = "goto_prev";
          "<leader>j" = "goto_next";
        };

        lspBuf = {
          gd = "definition";
          gD = "references";
          gt = "type_definition";
          gi = "implementation";
          K = "hover";
          "<F2>" = "rename";
          "<leader>la" = "code_action";
        };
      };

      servers = {
        clangd.enable = true;
        lua_ls.enable = true;
        nixd.enable = true;
        ts_ls.enable = true;

        # For PHP
        phpactor = {
          enable = true;
          filetypes = [
            "php"
            "phtml"
            "blade"
          ];
        };

        # For Rust
        rust_analyzer = {
          enable = true;
          installCargo = true;
          installRustc = true;
        };
      };
    };
  };
}
